# Esqueleto de carga en listados (skeleton)

Guía para llevar a otra app Flutter el patrón de los listados: mientras llegan los datos se
muestran tarjetas «fantasma» con la forma de las reales, en lugar de un spinner. Incluye
también los estados de error, vacío y datos sin conexión, que van juntos.

Código de referencia en esta app:

| Pieza | Fichero |
| --- | --- |
| Estado de carga (`Idle`/`Loading`/`Data`/`Failure`) | `lib/utils/load_state.dart` |
| Esqueleto animado | `lib/components/card_skeleton_list.dart` |
| Pinta un estado (carga, error, vacío, datos) | `lib/components/async_state_view.dart` |
| Cuerpo común de las listas (+ refresco y aviso offline) | `lib/components/async_list_body.dart` |
| Provider que produce el estado | `lib/providers/cached_list_provider.dart` |

## Idea general

1. El provider expone un `LoadState<T>` (sealed class), no un `bool isLoading`.
2. Un widget genérico (`AsyncStateView`) hace `switch` sobre ese estado y decide qué pintar.
3. Mientras el estado es `Idle` o `Loading`, pinta el **esqueleto** en vez de un spinner.
4. Cada pantalla de lista solo pasa el estado, los textos y un `builder` con su `ListView`.

Así la lógica de «¿qué se ve ahora?» vive en un único sitio y todas las listas se comportan igual.

## 1. El estado

```dart
sealed class LoadState<T> { const LoadState(); }
class Idle<T> extends LoadState<T> { const Idle(); }
class Loading<T> extends LoadState<T> { const Loading(); }
class Data<T> extends LoadState<T> {
  const Data(this.value, {this.stale = false, this.updatedAt});
  final T value;
  final bool stale;          // datos de caché que no se han podido revalidar
  final DateTime? updatedAt;
}
class Failure<T> extends LoadState<T> { const Failure(this.error); final Object error; }
```

Con `sealed`, el `switch` obliga a cubrir todos los casos: si añades un estado, el compilador
señala dónde falta.

## 2. El esqueleto

Un `ListView` no desplazable con N tarjetas de relleno que **imitan la geometría de la real**
(mismo alto, mismo radio, bloque de icono + dos líneas de texto) y un pulso de opacidad.

Decisiones que importan:

- **Pulso con `FadeTransition`**, no shimmer. No necesita paquetes y es barato (una sola
  animación compartida por todas las tarjetas).
- **Respeta «reducir animaciones»:** si `MediaQuery.disableAnimationsOf(context)` es true, se
  para el controlador y las tarjetas quedan fijas.
- **Colores del tema**, nunca fijos: fondo `surfaceContainerHighest` y relleno de las barras
  `onSurface` con alpha 0,08. Funciona igual en claro y oscuro.
- **Accesibilidad:** `Semantics(label: …, liveRegion: true)` anuncia «Cargando…» una vez, y
  `ExcludeSemantics` evita que el lector recorra 6 rectángulos vacíos.
- **`NeverScrollableScrollPhysics`:** el esqueleto no se desplaza.
- **Recuerda parar el `AnimationController`** en `dispose`.

Versión portable (cambia `AppSpacing`/`AppRadius` por tus valores o por constantes locales):

```dart
class CardSkeletonList extends StatefulWidget {
  const CardSkeletonList({
    super.key,
    required this.semanticLabel,
    this.count = 6,
    this.itemHeight = 96,
  });
  final String semanticLabel;
  final int count;
  final double itemHeight;

  @override
  State<CardSkeletonList> createState() => _CardSkeletonListState();
}

class _CardSkeletonListState extends State<CardSkeletonList>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 900));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: widget.semanticLabel,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          itemCount: widget.count,
          itemBuilder: (_, __) => FadeTransition(
            opacity: Tween(begin: 0.45, end: 1.0).animate(_pulse),
            child: _SkeletonCard(height: widget.itemHeight, scheme: scheme),
          ),
        ),
      ),
    );
  }
}
```

`_SkeletonCard` es un `Container` con `margin` inferior, `padding`, `BorderRadius` y un `Row`:
un cuadrado de `height - 2 * padding` y una `Column` con dos barras de ancho
`FractionallySizedBox` (por ejemplo 0,7 y 0,45).

## 3. El widget que decide qué se ve

```dart
Widget build(BuildContext context) => switch (state) {
  Idle() || Loading() => loadingSkeleton ?? spinnerConMensaje,
  Failure(:final error) => mensajeDeError(error, onRetry),
  Data(:final value) when (isEmpty?.call(value) ?? (value is Iterable && value.isEmpty)) =>
      mensajeVacio,
  Data(:final value) => builder(context, value),
};
```

Puntos clave:

- `loadingSkeleton` es **opcional**: el mismo widget sirve a pantallas con spinner y a las que
  usan esqueleto.
- `isEmpty` permite decidir «vacío» sobre los datos **ya filtrados** (si hay filtros, la lista
  total puede tener datos y la visible no).
- El error distingue **sin conexión** de **error genérico** (icono y texto distintos) y ofrece
  «Reintentar».

## 4. El cuerpo de la lista

`AsyncListBody<T>` envuelve lo anterior y añade lo que toda lista necesita:

- Banner de **datos sin conexión** cuando `isOffline` y hay datos (`Data.stale`).
- `RefreshIndicator` (pull-to-refresh) alrededor del `builder`.
- Pasa `CardSkeletonList(semanticLabel: loadingLabel)` como `loadingSkeleton`.

Uso en una pantalla:

```dart
AsyncListBody<Mission>(
  state: provider.state,
  isOffline: provider.isOffline,
  loadingLabel: l10n.loadingMissions,
  emptyTitle: l10n.noMissionsFound,
  emptySubtitle: l10n.tryAdjustingFilters,
  onRetry: provider.fetchMissions,
  onRefresh: () => provider.refresh(force: true),
  isEmpty: (_) => provider.missions.isEmpty,   // sobre la lista filtrada
  builder: (context, _) => ListView.builder(
    physics: const AlwaysScrollableScrollPhysics(), // para que funcione el refresco
    itemCount: provider.missions.length,
    itemBuilder: (context, i) => MissionCard(provider.missions[i]),
  ),
)
```

El `ListView` del `builder` debe usar `AlwaysScrollableScrollPhysics`; si no, con pocos datos el
gesto de refrescar no se activa.

## 5. Cuándo se muestra el esqueleto

Esta es la parte que más se rompe al copiar el patrón. El provider usa
**stale-while-revalidate**:

- **Primera carga sin datos** → `Loading` → esqueleto.
- **Hay datos de caché** → `Data(stale: true)` al instante (sin esqueleto) y se revalida en
  segundo plano.
- **Pull-to-refresh con datos** → se mantienen los datos; el esqueleto no reaparece.
- **Cambio de idioma o de filtro de datos** → se vacía y vuelve a `Loading` solo si no hay
  caché de ese idioma.

Regla: `if (_state is! Data) _state = const Loading();` antes de pedir los datos. Nunca vuelvas
a `Loading` si ya tienes datos que enseñar.

## 6. Pasos para meterlo en otra app

1. Copia `LoadState`, `CardSkeletonList`, `AsyncStateView` y `AsyncListBody`.
2. Sustituye `AppSpacing`/`AppRadius` y los textos localizados (`errorOffline`,
   `errorLoadingData`, `retry`) por los de tu proyecto.
3. Haz que tus providers/controladores publiquen un `LoadState<List<T>>` y sigan la regla de la
   sección 5.
4. Cambia `count` e `itemHeight` para que el esqueleto tenga el alto de **tu** tarjeta; si tus
   tarjetas son muy distintas (p. ej. con imagen grande), edita `_SkeletonCard` para imitar su
   estructura.
5. Si tienes listas de más de un tipo de tarjeta, pasa `loadingSkeleton` propio a
   `AsyncStateView` (o `AsyncListBody`) en lugar de tocar el widget común.
6. Si no usas Provider, el patrón es el mismo con Riverpod/Bloc/`ValueNotifier`: lo único que
   necesitas es un `LoadState` observable.

## 7. Qué probar

- `Loading` muestra el esqueleto (y no un spinner) y expone su etiqueta semántica.
- `Failure` con error de red y con otro error muestran textos distintos y «Reintentar» llama a
  `onRetry`.
- `Data` vacío muestra el estado vacío; `isEmpty` se aplica sobre los datos filtrados.
- Con `MediaQuery(disableAnimations: true)` el esqueleto no anima (en tests,
  `pumpAndSettle` termina).
- **En tests de widgets, un esqueleto animándose impide que `pumpAndSettle` acabe.** Carga los
  datos antes de montar la pantalla (en esta app, con `tester.runAsync` y los providers de
  `FixtureProviders`), o usa `pump` con duraciones fijas.

Ejemplos en `test/async_state_view_test.dart` y `test/async_list_body_test.dart`.

## Errores típicos

- Usar `bool isLoading` + `bool hasError` + `List? data`: genera combinaciones imposibles.
  Un `LoadState` sealed no las permite.
- Esqueleto con altura distinta de la tarjeta real: la lista «salta» al cargar.
- Mostrar esqueleto en cada refresco: parpadeo innecesario y se pierde la posición de scroll.
- Colores fijos en el esqueleto: en modo oscuro se ve un bloque blanco.
- Olvidar `liveRegion`/`ExcludeSemantics`: el lector de pantalla lee decenas de elementos vacíos.
- No parar el `AnimationController` en `dispose`: fuga y errores en tests.
