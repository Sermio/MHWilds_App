import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/providers/filters/mission_filter.dart';
import 'package:mhwilds_app/providers/missions_provider.dart';

import 'cached_list_provider_contract.dart';

void main() {
  cachedListProviderContract<MissionsProvider>(
    'MissionsProvider',
    fixture: 'missions',
    create: (api) => MissionsProvider(api: api),
    total: (p) => p.all.length,
    filter: (p) =>
        p.setFilter(const MissionFilter(kind: MissionKind.optional)),
    visible: (p) => p.missions.length,
  );
}
