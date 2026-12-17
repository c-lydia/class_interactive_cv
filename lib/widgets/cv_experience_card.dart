import 'package:flutter/material.dart';

import '../themes/skill_icons.dart';
import '../themes/theme.dart';
import 'cv_card.dart';
import 'cv_contribution_row.dart';

class CvExperienceCard extends StatelessWidget {
  const CvExperienceCard({
    super.key,
    required this.layout,
    required this.icon,
    required this.organization,
    required this.category,
    required this.role,
    required this.description,
    required this.contributions,
    required this.technologies,
    this.dates,
  });

  final CvLayoutMode layout;
  final IconData icon;
  final String organization;
  final String category;
  final String role;
  final String description;
  final String? dates;
  final List<CvContributionRow> contributions;
  final List<String> technologies;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final border = theme.colorScheme.outline;
    final chips = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final technology in technologies)
          Chip(
            avatar: ExcludeSemantics(
              child: Icon(
                CvSkillIcons.forSkill(technology),
                size: 16,
                color: theme.colorScheme.primary,
              ),
            ),
            label: Text(technology),
            labelStyle: theme.textTheme.labelSmall,
            backgroundColor: theme.colorScheme.surface,
            side: BorderSide(color: border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(CvLayout.chipRadius),
            ),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
      ],
    );

    return CvCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Icon(
                    icon,
                    size: 28,
                    color: theme.colorScheme.secondary,
                  ),
                ),
                if (layout == CvLayoutMode.laptop)
                  VerticalDivider(width: 24, thickness: 1, color: border)
                else
                  const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            organization,
                            style: theme.textTheme.titleMedium,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: theme.colorScheme.primary,
                              ),
                              borderRadius: BorderRadius.circular(
                                CvLayout.chipRadius,
                              ),
                            ),
                            child: Text(
                              category,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(role, style: theme.textTheme.bodyMedium),
                      if (dates != null) ...[
                        const SizedBox(height: 8),
                        Text(dates!, style: theme.textTheme.labelSmall),
                      ],
                      if (layout != CvLayoutMode.mobile) ...[
                        const SizedBox(height: 8),
                        Text(description, style: theme.textTheme.bodyMedium),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (layout == CvLayoutMode.mobile) ...[
            Divider(height: 24, color: border),
            Text(description, style: theme.textTheme.bodyMedium),
          ],
          const SizedBox(height: 16),
          Container(
            decoration: layout == CvLayoutMode.wide
                ? ShapeDecoration(
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                      side: BorderSide(color: border),
                    ),
                  )
                : null,
            child: Column(
              children: [
                for (var index = 0; index < contributions.length; index++) ...[
                  if (layout == CvLayoutMode.laptop ||
                      (layout == CvLayoutMode.wide && index > 0))
                    Divider(
                      height: 1,
                      thickness: CvLayout.borderWidth,
                      color: border,
                    ),
                  if (layout == CvLayoutMode.mobile && index > 0)
                    const SizedBox(height: 8),
                  contributions[index],
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (layout == CvLayoutMode.wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('TECHNOLOGY', style: theme.textTheme.labelSmall),
                ),
                const SizedBox(width: 16),
                Expanded(child: chips),
              ],
            )
          else
            chips,
        ],
      ),
    );
  }
}
