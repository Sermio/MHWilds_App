import 'package:flutter/material.dart';
import 'package:mhwilds_app/components/app_bar_background.dart';
import 'package:mhwilds_app/components/label_value_row.dart';
import 'package:mhwilds_app/components/material_image.dart';
import 'package:mhwilds_app/components/monster_icon.dart';
import 'package:mhwilds_app/components/section_heading.dart';
import 'package:mhwilds_app/l10n/gen_l10n/app_localizations.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/screens/item_details.dart';
import 'package:mhwilds_app/screens/map_details.dart';
import 'package:mhwilds_app/screens/monster_details.dart';
import 'package:mhwilds_app/utils/asset_ids.g.dart';
import 'package:mhwilds_app/utils/mission_labels.dart';
import 'package:mhwilds_app/utils/spacing.dart';

/// La API incrusta monstruos, zona e ítems en la misión: no hace falta cargar
/// sus catálogos para mostrarlos.
class MissionDetails extends StatelessWidget {
  const MissionDetails({super.key, required this.mission});

  final Mission mission;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final m = mission;
    final textTheme = Theme.of(context).textTheme;
    final obj = m.objective;
    final rew = m.rewards;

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
            if (obj.maxPlayers != null)
              row(l10n.missionMaxPlayers, '${obj.maxPlayers}'),
            if (obj.locationId != null) _Location(objective: obj),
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
          if (rew != null && !rew.isEmpty) ...[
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
  const _Location({required this.objective});

  final MissionObjective objective;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final name = objective.locationName ?? l10n.unknownMap;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: LabelValueRow(
        label: Text(l10n.missionLocation, style: textTheme.bodyMedium),
        // Sin imágenes del mapa no hay nada que abrir: texto plano.
        value: locationMapAssets.containsKey(objective.locationId)
            ? TextButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            MonsterMapDetails(mapId: objective.locationId!))),
                child: Text(name),
              )
            : Text(name, style: textTheme.bodyMedium),
      ),
    );
  }
}

class _Target extends StatelessWidget {
  const _Target({required this.target});

  final MonsterTarget target;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: SizedBox(
        width: 44,
        height: 44,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: MonsterIcon(target.monsterId),
        ),
      ),
      title: Text('${target.name} × ${target.count}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => MonsterDetails(monsterId: target.monsterId))),
    );
  }
}

class _ItemReward extends StatelessWidget {
  const _ItemReward({required this.reward});

  final MissionItemReward reward;

  @override
  Widget build(BuildContext context) {
    final item = reward.item;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: MaterialImage(item: item, width: 40, height: 40),
      title: Text('${item.name} × ${reward.amount}'),
      trailing: Text('${reward.chance}%',
          style: Theme.of(context).textTheme.bodyMedium),
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => ItemDetails(item: item))),
    );
  }
}
