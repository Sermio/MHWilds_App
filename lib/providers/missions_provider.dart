import 'package:mhwilds_app/api/missions_api.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/providers/catalog_provider.dart';
import 'package:mhwilds_app/providers/filters/mission_filter.dart';
import 'package:mhwilds_app/utils/load_state.dart';

class MissionsProvider extends CatalogProvider<Mission, MissionFilter> {
  MissionsProvider({super.api}) : super(const MissionFilter());

  List<Mission> get missions => visible;

  Future<void> fetchMissions() => fetch();

  @override
  Stream<Data<List<Mission>>> watch({required bool force}) =>
      MissionsApi.watchMissions(force: force, lang: language, api: api);

  /// Por tipo (historia primero) y, dentro de cada uno, por el orden del juego.
  @override
  List<Mission> prepare(List<Mission> data) => data
    ..sort((a, b) {
      final k = a.kind.index.compareTo(b.kind.index);
      return k != 0 ? k : a.sort.compareTo(b.sort);
    });

  @override
  List<Mission> applyFilter(List<Mission> items, MissionFilter filter) =>
      filterMissions(items, filter);
}
