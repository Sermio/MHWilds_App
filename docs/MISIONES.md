# Misiones y monstruos pequeños

La API (`wilds.mhdb.io`) publicó misiones y monstruos pequeños el 2026-12-18.
La sección **Misiones** ya lee la API: hasta esa fecha usaba un JSON empaquetado
sacado de la rama `feature/missions` de
[LartTyler/mhdb-wilds-data](https://github.com/LartTyler/mhdb-wilds-data).

## Ficheros

| Fichero | Función |
| --- | --- |
| `lib/models/mission.dart` | `Mission`, `MissionObjective`, `MissionRewards`, `MissionKind`, `ObjectiveKind` y `cleanGameText`. |
| `lib/api/missions_api.dart` | `CachedApi.watch('missions', …)`, con caché y versionado como el resto. |
| `lib/providers/missions_provider.dart` | Ordena por tipo y orden del juego, y aplica el filtro. |
| `lib/providers/filters/mission_filter.dart` | `MissionFilter` (tipo y texto) y `filterMissions`. |
| `lib/screens/missions_list.dart` | Lista con búsqueda y chips por tipo. |
| `lib/screens/mission_details.dart` | Detalle: objetivo, zona, monstruos, tareas y recompensas. |
| `lib/utils/mission_labels.dart` | Textos traducidos de los tipos de misión y de objetivo. |
| `test/missions_test.dart`, `test/missions_provider_test.dart` | Modelo, provider y pantallas; fixture en `test/fixtures/missions.json`. |

## Esquema de la API

- `id` es único; `gameId` solo es único dentro de un mismo `kind`.
- Textos ya traducidos al idioma pedido. Los saltos de línea del juego (`\r\n`)
  siguen llegando: `cleanGameText` los quita y une las palabras partidas.
- `rewards.items[].item` es un `Item` completo; `objective.location` y
  `objective.target.monster` traen `id` y `name`. El detalle no necesita cargar
  los catálogos de ítems, zonas ni monstruos.
- `target` es un objeto según la documentación; el modelo acepta también una
  lista y suma los monstruos repetidos.
- Tipos de misión desconocidos se ignoran en lugar de romper la app.

## Limitaciones conocidas (2026-12-18)

- `objective` llega en 170 de 216 misiones: todas las optional y assignment, y
  parte de las de historia (las de «habla con X» no tienen). Llegó vacío en la
  primera importación y se corrigió en la versión `2026-12-18T19:25:53Z`.
- `target` es un solo objeto (`monster`, `count`); las 9 zonas y todos los
  monstruos objetivo existen en sus catálogos.
- `requirements` (rango de cazador, jugadores máximos) no viene en ninguna
  misión aunque la documentación lo describe: esas filas y la etiqueta de rango
  de la lista no se muestran hasta que llegue.
- 39 misiones tienen `rewards: null`.
- Faltan event quests, Free Challenge y *Proof of a Hero*.

## Monstruos pequeños

- `MonstersApi` pide `?includeSmallMonsters=true` y guarda la caché con la clave
  `monsters_all` (con `monsters` serviría la lista vieja, solo de grandes). El
  parámetro es obligatorio hasta el 2027-01-23; después la API los incluye
  siempre y lo ignora, así que no hay que tocar nada ese día.
- Se muestran en la lista de monstruos junto a los grandes. No traen `size`,
  `resistances`, `weaknesses`, `tips` ni `variants`. En el detalle se ocultan el
  rango de tamaño (antes se inventaba a partir de la vida base) y la tarjeta de
  debilidades si no hay ninguna.
- `ItemDetails` usa el ítem completo del catálogo si lo tiene: los incrustados
  (recompensas de misiones) no traen `recipes`.
- El campo `kind` (`large`/`small`) que anuncia la documentación todavía no
  llega en la respuesta. Si se quiere un filtro grande/pequeño, usar `kind` y,
  mientras falte, `size == null`.
- `scripts/generate_asset_ids.dart` pide también los pequeños, y las variantes
  como «Ceratonoth (Male)» usan la imagen del nombre base. Todos los
  monstruos tienen imagen (la de Omega Micros se reescaló de 80 a 200 px).

## Pendiente

- Comprobar el aspecto en emulador (lista, detalle, modo oscuro y alemán a texto grande).
- Filtros de misiones por zona o por monstruo.
- Filtro grande/pequeño en la lista de monstruos, si se quiere.
