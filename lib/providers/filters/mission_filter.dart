import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/providers/catalog_provider.dart';

class MissionFilter extends CatalogFilter {
  const MissionFilter({this.kind, this.name = ''});

  final MissionKind? kind;
  final String name;

  MissionFilter copyWith({MissionKind? Function()? kind, String? name}) =>
      MissionFilter(
        kind: kind != null ? kind() : this.kind,
        name: name ?? this.name,
      );

  @override
  List<Object?> get props => [kind, name];
}

List<Mission> filterMissions(List<Mission> missions, MissionFilter filter) {
  final name = filter.name.trim().toLowerCase();
  return missions.where((m) {
    if (filter.kind != null && m.kind != filter.kind) return false;
    return name.isEmpty ||
        m.title.toLowerCase().contains(name) ||
        (m.clientName ?? '').toLowerCase().contains(name);
  }).toList();
}
