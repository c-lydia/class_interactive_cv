import 'package:flutter/material.dart';

import '../themes/theme.dart';
import '../themes/skill_icons.dart';

class CvSkillCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> skills;

  const CvSkillCard({
    super.key,
    required this.icon,
    required this.title,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: Theme.of(context).colorScheme.surface,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(
            color: Theme.of(context).colorScheme.outline,
            width: CvLayout.borderWidth
          )
        )
      ),
      padding: const EdgeInsets.all(12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide =
              constraints.maxWidth >=
              500 * MediaQuery.textScalerOf(context).scale(1);
          final chips = Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in skills)
                Chip(
                  avatar: ExcludeSemantics(
                    child: Icon(
                      CvSkillIcons.forSkill(skill),
                      size: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  label: Text(skill),
                  labelStyle: Theme.of(context).textTheme.labelSmall,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(
                      CvLayout.chipRadius,
                    ),
                  ),
                ),
            ],
          );

          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                const SizedBox(width: CvLayout.cardSpacing),
                Container(
                  width: CvLayout.borderWidth,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(width: CvLayout.cardSpacing),
                Expanded(
                  child: wide
                      ? Row(
                          children: [
                            SizedBox(
                              width: 200,
                              child: Text(
                                title,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                            const SizedBox(width: CvLayout.cardSpacing),
                            Expanded(flex: 2, child: chips),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 8),
                            chips,
                          ],
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
