import 'package:mhwilds_app/l10n/gen_l10n/app_localizations.dart';
import 'package:mhwilds_app/models/mission.dart';

String missionKindLabel(AppLocalizations l10n, MissionKind kind) =>
    switch (kind) {
      MissionKind.main => l10n.missionKindMain,
      MissionKind.side => l10n.missionKindSide,
      MissionKind.extra => l10n.missionKindExtra,
      MissionKind.optional => l10n.missionKindOptional,
      MissionKind.assignment => l10n.missionKindAssignment,
    };

String objectiveKindLabel(AppLocalizations l10n, ObjectiveKind kind) =>
    switch (kind) {
      ObjectiveKind.hunt => l10n.objectiveKindHunt,
      ObjectiveKind.kill => l10n.objectiveKindKill,
      ObjectiveKind.capture => l10n.objectiveKindCapture,
      ObjectiveKind.collect => l10n.objectiveKindCollect,
      ObjectiveKind.transport => l10n.objectiveKindTransport,
      ObjectiveKind.arena => l10n.objectiveKindArena,
      ObjectiveKind.bossRush => l10n.objectiveKindBossRush,
      ObjectiveKind.repel => l10n.objectiveKindRepel,
      ObjectiveKind.unknown => l10n.unknown,
    };
