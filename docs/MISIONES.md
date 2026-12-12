# Misiones

Estado de la sección **Misiones** y plan para pasar de los datos empaquetados a la API real.

## Qué se ha hecho

La API pública (`wilds.mhdb.io`) aún no sirve misiones. Los datos salen de la rama
`feature/missions` de [LartTyler/mhdb-wilds-data](https://github.com/LartTyler/mhdb-wilds-data/tree/feature/missions)
(fichero `output/merged/Missions.json`), copiado como asset. El autor avisa de que
los campos pueden cambiar antes de terminar la funcionalidad.

### Ficheros

| Fichero | Función |
| --- | --- |
| `assets/data/missions.json` | Salida del merger, tal cual. 243 entradas y 15 idiomas. Declarado en `pubspec.yaml`. |
| `lib/models/mission.dart` | `Mission`, `MissionObjective`, `MissionRewards`, `MissionKind`, `ObjectiveKind` y `localizedText`. |
| `lib/api/missions_api.dart` | Lee el asset y emite `Data`. **Es lo único que cambia al usar la API.** |
| `lib/providers/missions_provider.dart` | Ordena por tipo y orden del juego, y aplica el filtro. |
| `lib/providers/filters/mission_filter.dart` | `MissionFilter` (tipo y texto) y `filterMissions`. |
| `lib/screens/missions_list.dart` | Lista con búsqueda y chips por tipo. |
| `lib/screens/mission_details.dart` | Detalle: objetivo, zona, monstruos, tareas y recompensas. |
| `lib/utils/mission_labels.dart` | Textos traducidos de los tipos de misión y de objetivo. |
| `test/missions_test.dart` | Modelo, datos reales, provider y pantallas. |

También cambiaron:
- `AppSection.missions` en `app_section.dart` y el registro en `data_providers.dart`.
- `Monster.gameId`, que antes se descartaba.
- 35 claves `mission*` / `objectiveKind*` / `missions` en los ARB de en, es, fr, de, it, pl y pt (más `loadingMissions` en pt_BR).
- `test/overflow_helper.dart`, que ahora precarga las misiones, y `test/app_section_test.dart`.

### Decisiones sobre los datos

- **`game_id` no es único.** La clave es `(gameId, kind)`; las copias idénticas que solo difieren en `sort` se descartan.
- **Objetivos repetidos** (dos Ajarakan con `count: 1`) se suman en una entrada con `count: 2`.
- **Tipos nuevos** que el merger añada (`kind` desconocido) se ignoran en lugar de romper la app.
- **Textos:** se elige el idioma de la app, con fallback a inglés y luego a cualquiera. Se eliminan los saltos de línea del juego y se unen las palabras partidas con guion.
- **Referencias por `gameId`:** monstruos, ítems y zonas se resuelven con el `gameId` de sus catálogos.

### Limitaciones conocidas de los datos

- Los **monstruos pequeños** no existen en `LargeMonsters`; se muestran como «Monstruos pequeños × N».
- 4 zonas no están en `Stage.json`: Rimechain Peak, Wounded Hollow, y las usadas por Zoh Shia y Gogmazios. Se muestran como «Mapa desconocido».
- Faltan event quests, Free Challenge y *Proof of a Hero* (documentado por el autor).
- Las **condiciones de desbloqueo** (`QuestOpenData`) no salen en el JSON.
- Misiones de historia consecutivas repiten el mismo `objective` (p. ej. 28 y 29, 42 y 43), aunque la primera solo tenga tareas de «habla con X».
- 39 misiones main/side/extra tienen `rewards: null`.

## Cómo sustituir el asset por la API real

Cuando la API publique las misiones:

1. **Comprueba el endpoint y el esquema.** Mira la documentación (https://docs.wilds.mhdb.io) o llama a `https://wilds.mhdb.io/en/missions`. Compara los campos con `Mission.tryFromJson`. Es probable que cambien nombres (camelCase en lugar de `snake_case`), que los textos vengan ya en un solo idioma (`title: "…"` en vez de un mapa por idioma) y que las referencias sean ids de la API en vez de `game_id`.
2. **Adapta el modelo** al esquema real. Si los textos ya vienen resueltos, `localizedText` y la limpieza de saltos de línea dejan de ser necesarios (valora mantener la limpieza). Mantén `(id, kind)` como clave solo si siguen existiendo duplicados.
3. **Cambia `MissionsApi`** para usar la caché y el versionado como el resto de entidades:
   ```dart
   static Stream<Data<List<Mission>>> watchMissions(
           {bool force = false, String? lang, CachedApi? api}) =>
       (api ?? CachedApi.shared)
           .watch('missions', _parse, force: force, lang: lang);
   ```
   con `_parse` igual que en `LocationsApi`.
4. **En `MissionsProvider`**, pasa `force`, `language` y `api` a esa llamada, como hace `LocationsProvider`: `MissionsApi.watchMissions(force: force, lang: language, api: api)`.
5. **Resolución de referencias.** Si la API usa ids propios en vez de `game_id`, cambia las búsquedas de `mission_details.dart` (`gameId` → `id`) y el campo `Monster.gameId` deja de hacer falta para esto.
6. **Tests:**
   - Añade `test/fixtures/missions.json` con un extracto de la API.
   - Registra el endpoint `missions` en `_fixtureByEndpoint` de `test/overflow_helper.dart`.
   - Añade `test/missions_provider_test.dart` con `cachedListProviderContract` (como `locations_provider_test.dart`).
   - Adapta `test/missions_test.dart`: quita los tests que leen `assets/data/missions.json`.
7. **Limpieza:** borra `assets/data/missions.json` y la entrada `assets/data/` de `pubspec.yaml` (si no queda nada más ahí), y quita `rootBundle` de `missions_api.dart`.
8. **Ejecuta** `flutter analyze` y `flutter test`.

## Mientras tanto: actualizar el asset

Si el autor publica cambios en la rama antes de que exista la API:

```bash
gh api "repos/LartTyler/mhdb-wilds-data/contents/output/merged/Missions.json?ref=feature/missions" \
  -H "Accept: application/vnd.github.raw" > assets/data/missions.json
flutter test test/missions_test.dart
```

Los tests de «datos reales» avisan si cambia la estructura (duplicados, títulos vacíos, quests sin cliente u objetivo).

## Pendiente

- Comprobar el aspecto en emulador (lista, detalle, modo oscuro y alemán a texto grande).
- Decodificar el JSON en un isolate si se nota lento en móviles modestos.
- Recortar el asset a los idiomas de la app (ahora 15) para reducir el tamaño.
- Mostrar condiciones de desbloqueo cuando el JSON las incluya.
- Filtros por zona o por monstruo.
- Resolver los monstruos pequeños y las 4 zonas sin catálogo cuando haya datos.
- Revisar `git diff`: un `dart format` reformateó por error 12 ficheros ajenos a esta función (`async_state_view`, `armor_set`, `weapon`, `armor_crafting_section`, `build_optimizer_screen`, `item_details`, `monster_details`, `skill_details`, `crafting_costs`, `item_icon_asset_resolver`, `review_service`, `weapon_tree_builder`). Son solo cambios de formato y conviene descartarlos antes de hacer commit.
