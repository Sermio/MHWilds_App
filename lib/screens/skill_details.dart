import 'package:flutter/material.dart';
import 'package:mhwilds_app/components/app_bar_background.dart';
import 'package:mhwilds_app/components/set_piece_tag.dart';
import 'package:mhwilds_app/components/skill_sprite_icon.dart';
import 'package:mhwilds_app/l10n/gen_l10n/app_localizations.dart';
import 'package:mhwilds_app/providers/skills_provider.dart';
import 'package:provider/provider.dart';
import 'package:mhwilds_app/utils/spacing.dart';

class SkillDetails extends StatefulWidget {
  const SkillDetails({super.key, required this.skillsIds, this.skillsLevels});

  final List<int> skillsIds;
  final List<int>? skillsLevels;

  @override
  State<SkillDetails> createState() => _SkillDetailsState();
}

class _SkillDetailsState extends State<SkillDetails> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<SkillsProvider>(context, listen: false);

      if (!provider.hasData) {
        await provider.fetchSkills();
      }

      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final skillsProvider = context.watch<SkillsProvider>();

    final filteredSkills = skillsProvider.allSkills
        .where((skill) => widget.skillsIds.contains(skill.id))
        .toList();

    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: const AppBarBackground(),
        title: Text(l10n.skillDetails),
        centerTitle: true,
      ),
      body: skillsProvider.isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: colorScheme.primary),
                  const SizedBox(height: 16),
                  Text(
                    l10n.loadingSkills,
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.7)),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  ...filteredSkills.asMap().entries.map((entry) {
                    final index = entry.key;
                    final skill = entry.value;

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
                      child: Column(
                        children: [
                          // Header de la skill
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.xl),
                            decoration: BoxDecoration(
                              color: colorScheme.surface,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              children: [
                                // Imagen de la skill
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.md),
                                  ),
                                  child: ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.md),
                                    child: SkillSpriteIcon(
                                      iconId: skill.icon?.id,
                                      iconKind: skill.icon?.kind,
                                      size: 80,
                                      fallback: Icon(
                                        Icons.auto_awesome,
                                        size: 40,
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                // Nombre de la skill
                                Text(
                                  skill.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: colorScheme.onSurface),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                // Descripción de la skill
                                if (skill.description.isNotEmpty) ...[
                                  Text(
                                    skill.description,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                            color: colorScheme.onSurface
                                                .withValues(alpha: 0.8),
                                            height: 1.4),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ],
                            ),
                          ),

                          // Sección de rangos
                          Padding(
                            padding: const EdgeInsets.all(AppSpacing.xl),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.skillRanks,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ...skill.ranks.map((rank) {
                                  final bool isCurrentLevel =
                                      widget.skillsLevels != null &&
                                          index < widget.skillsLevels!.length &&
                                          rank.level ==
                                              widget.skillsLevels![index];

                                  return Container(
                                    margin: const EdgeInsets.only(
                                        bottom: AppSpacing.lg),
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: isCurrentLevel
                                          ? colorScheme.primary
                                              .withValues(alpha: 0.1)
                                          : colorScheme.surfaceContainerHighest,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: isCurrentLevel
                                            ? colorScheme.primary
                                                .withValues(alpha: 0.3)
                                            : colorScheme.outlineVariant,
                                        width: isCurrentLevel ? 2 : 1,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: AppSpacing.md,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: isCurrentLevel
                                                    ? colorScheme.primary
                                                    : colorScheme.onSurface
                                                        .withValues(alpha: 0.4),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        AppRadius.lg),
                                              ),
                                              child: Text(
                                                '${AppLocalizations.of(context)!.level} ${rank.level}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: isCurrentLevel
                                                            ? colorScheme
                                                                .onPrimary
                                                            : colorScheme
                                                                .surface),
                                              ),
                                            ),
                                            if (rank.setPiecesRequired > 0) ...[
                                              const SizedBox(width: 8),
                                              SetPieceTag(
                                                count: rank.setPiecesRequired,
                                              ),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          rank.description,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                  color: colorScheme.onSurface,
                                                  height: 1.4,
                                                  fontWeight: isCurrentLevel
                                                      ? FontWeight.w500
                                                      : FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 40),
                ],
              ),
            ),
    );
  }
}
