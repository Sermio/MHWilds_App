import 'package:flutter/material.dart';
import 'package:mhwilds_app/components/app_bar_background.dart';
import 'package:mhwilds_app/components/label_value_row.dart';
import 'package:mhwilds_app/components/material_image.dart';
import 'package:mhwilds_app/components/monster_icon.dart';
import 'package:mhwilds_app/components/section_heading.dart';
import 'package:mhwilds_app/l10n/gen_l10n/app_localizations.dart';
import 'package:mhwilds_app/models/item.dart';
import 'package:mhwilds_app/models/location.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/models/monster.dart';
import 'package:mhwilds_app/providers/items_provider.dart';
import 'package:mhwilds_app/providers/locations_provider.dart';
import 'package:mhwilds_app/providers/monsters_provider.dart';
import 'package:mhwilds_app/screens/item_details.dart';
import 'package:mhwilds_app/screens/map_details.dart';
import 'package:mhwilds_app/screens/monster_details.dart';
import 'package:mhwilds_app/utils/mission_labels.dart';
import 'package:mhwilds_app/utils/spacing.dart';
import 'package:provider/provider.dart';

class MissionDetails extends StatefulWidget {
  const MissionDetails({super.key, required this.mission});

  final Mission mission;

  @override
  State<MissionDetails> createState() => _MissionDetailsState();
}

class _MissionDetailsState extends State<MissionDetails> {
  @override
  void initState() {
    super.initState();
    // Monstruos, zonas e ítems se resuelven por gameId: hay que tenerlos cargados.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MonstersProvider>().fetch();
      context.read<LocationsProvider>().fetch();
      context.read<ItemsProvider>().fetch();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final m = widget.mission;
    final textTheme = Theme.of(context).textTheme;
    final obj = m.objective;
    final rew = m.rewards;
    final hasRewards = rew != null &&
        (rew.zenny > 0 ||
            rew.hunterRankPoints > 0 ||
            rew.guildPoints > 0 ||
            rew.items.isNotEmpty);

    Widget row(String label, String value) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: LabelValueRow(
              label: Text(label, style: textTheme.bodyMedium),
              value: Text(value,
                  style: textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600))),
        );

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: const AppBarBackground(),
        title: Text(m.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(missionKindLabel(l10n, m.kind),
              style: textTheme.labelLarge
                  ?.copyWith(color: Theme.of(context).colorScheme.primary)),
          if (m.description.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(m.description, style: textTheme.bodyMedium),
            ),
          const SizedBox(height: AppSpacing.lg),
          if (m.clientName != null) row(l10n.missionClient, m.clientName!),
          if (m.chapter != null)
            row(l10n.missionChapter(m.chapter!.major), m.chapter.toString()),
          if (m.level != null) row(l10n.missionLevel, '${m.level}'),
          if (m.timeLimitMinutes != null)
            row(l10n.missionTimeLimit,
                l10n.missionMinutes(m.timeLimitMinutes!)),
          if (m.lives != null) row(l10n.missionLives, '${m.lives}'),
          if (obj != null) ...[
            const SizedBox(height: AppSpacing.md),
            SectionHeading(title: l10n.missionObjective, icon: Icons.flag),
            const SizedBox(height: AppSpacing.md),
            row(l10n.missionObjective, objectiveKindLabel(l10n, obj.kind)),
            if (obj.hunterRank != null)
              row(l10n.missionHunterRank, '${obj.hunterRank}'),
            row(l10n.missionMaxPlayers, '${obj.maxPlayers}'),
            _Location(stageGameId: obj.stageGameId),
            const SizedBox(height: AppSpacing.sm),
            for (final t in obj.targets) _Target(target: t),
          ],
          if (m.tasks.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            SectionHeading(title: l10n.missionTasks, icon: Icons.checklist),
            const SizedBox(height: AppSpacing.sm),
            for (final (i, t) in m.tasks.indexed)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(radius: 12, child: Text('${i + 1}')),
                title: Text(t),
              ),
          ],
          if (hasRewards) ...[
            const SizedBox(height: AppSpacing.md),
            SectionHeading(
                title: l10n.missionRewards, icon: Icons.card_giftcard),
            const SizedBox(height: AppSpacing.md),
            if (rew.zenny > 0) row(l10n.missionZenny, '${rew.zenny}'),
            if (rew.hunterRankPoints > 0)
              row(l10n.missionHrPoints, '${rew.hunterRankPoints}'),
            if (rew.guildPoints > 0)
              row(l10n.missionGuildPoints, '${rew.guildPoints}'),
            for (final i in rew.items) _ItemReward(reward: i),
          ],
        ],
      ),
    );
  }
}

class _Location extends StatelessWidget {
  const _Location({required this.stageGameId});

  final int stageGameId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final MapData? zone = context
        .watch<LocationsProvider>()
        .all
        .where((z) => z.gameId == stageGameId)
        .firstOrNull;
    final name = zone?.name ?? l10n.unknownMap;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: LabelValueRow(
        label: Text(l10n.missionLocation, style: textTheme.bodyMedium),
        value: zone?.id == null
            ? Text(name, style: textTheme.bodyMedium)
            : TextButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => MonsterMapDetails(mapId: zone!.id!))),
                child: Text(name),
              ),
      ),
    );
  }
}

class _Target extends StatelessWidget {
  const _Target({required this.target});

  final MonsterTarget target;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final Monster? monster = context
        .watch<MonstersProvider>()
        .allMonsters
        .where((x) => x.gameId == target.monsterGameId)
        .firstOrNull;
    // Los monstruos pequeños no están en el catálogo de monstruos.
    final name = monster?.name ?? l10n.missionSmallMonsters;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: SizedBox(
        width: 44,
        height: 44,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: monster == null
              ? const Icon(Icons.pest_control)
              : MonsterIcon(monster.id),
        ),
      ),
      title: Text('$name × ${target.count}'),
      trailing: monster == null ? null : const Icon(Icons.chevron_right),
      onTap: monster == null
          ? null
          : () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => MonsterDetails(monsterId: monster.id))),
    );
  }
}

class _ItemReward extends StatelessWidget {
  const _ItemReward({required this.reward});

  final MissionItemReward reward;

  @override
  Widget build(BuildContext context) {
    final Item? item = context
        .watch<ItemsProvider>()
        .allItems
        .where((i) => i.gameId == reward.itemGameId)
        .firstOrNull;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: MaterialImage(item: item, width: 40, height: 40),
      title: Text('${item?.name ?? '…'} × ${reward.amount}'),
      trailing: Text('${reward.chance}%',
          style: Theme.of(context).textTheme.bodyMedium),
      onTap: item == null
          ? null
          : () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => ItemDetails(item: item))),
    );
  }
}
