import 'package:flutter/material.dart';
import 'package:mhwilds_app/components/async_list_body.dart';
import 'package:mhwilds_app/l10n/gen_l10n/app_localizations.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/providers/missions_provider.dart';
import 'package:mhwilds_app/screens/mission_details.dart';
import 'package:mhwilds_app/utils/mission_labels.dart';
import 'package:mhwilds_app/utils/spacing.dart';
import 'package:provider/provider.dart';

class MissionsList extends StatefulWidget {
  const MissionsList({super.key});

  @override
  State<MissionsList> createState() => _MissionsListState();
}

class _MissionsListState extends State<MissionsList> {
  // El filtro vive en MissionsProvider; aquí solo el controlador del texto.
  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(
        text: context.read<MissionsProvider>().filter.name);
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<MissionsProvider>().fetchMissions());
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<MissionsProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final filter = provider.filter;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerHighest,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 0),
            child: TextField(
              controller: _search,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.searchByName,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: colorScheme.surface,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: BorderSide.none),
              ),
              onChanged: (v) => provider.setFilter(filter.copyWith(name: v)),
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
              children: [
                for (final kind in <MissionKind?>[null, ...MissionKind.values])
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: ChoiceChip(
                      label: Text(kind == null
                          ? l10n.missionKindAll
                          : missionKindLabel(l10n, kind)),
                      selected: filter.kind == kind,
                      onSelected: (_) =>
                          provider.setFilter(filter.copyWith(kind: () => kind)),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AsyncListBody<Mission>(
              state: provider.state,
              isOffline: provider.isOffline,
              loadingLabel: l10n.loadingMissions,
              emptyTitle: l10n.noMissionsFound,
              emptySubtitle: l10n.tryAdjustingFilters,
              onRetry: provider.fetchMissions,
              onRefresh: () => provider.refresh(force: true),
              isEmpty: (_) => provider.missions.isEmpty,
              builder: (context, _) => ListView.builder(
                key: const PageStorageKey('missions-list'),
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                    top: AppSpacing.sm, bottom: AppSpacing.xl),
                itemCount: provider.missions.length,
                itemBuilder: (context, i) =>
                    _MissionCard(mission: provider.missions[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({required this.mission});

  final Mission mission;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final obj = mission.objective;
    final subtitle = mission.clientName ??
        (mission.chapter == null
            ? null
            : l10n.missionChapter(mission.chapter!.major));

    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MissionDetails(mission: mission)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mission.title, style: textTheme.titleMedium),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(subtitle,
                        style: textTheme.bodySmall
                            ?.copyWith(color: colorScheme.onSurfaceVariant)),
                  ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    _Tag(missionKindLabel(l10n, mission.kind),
                        colorScheme.primary),
                    if (obj != null)
                      _Tag(objectiveKindLabel(l10n, obj.kind),
                          colorScheme.secondary),
                    if (obj?.hunterRank != null)
                      _Tag('${l10n.missionHunterRank} ${obj!.hunterRank}',
                          colorScheme.tertiary),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Text(label,
            style: Theme.of(context)
                .textTheme
                .bodySmall!
                .copyWith(fontWeight: FontWeight.w600, color: color)),
      );
}
