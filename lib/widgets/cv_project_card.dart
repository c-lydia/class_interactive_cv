import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../themes/skill_icons.dart';
import '../themes/theme.dart';
import 'cv_card.dart';

class CvProjectCard extends StatelessWidget {
  const CvProjectCard({
    super.key,
    required this.layout,
    required this.icon,
    required this.title,
    required this.category,
    required this.description,
    required this.technologies,
    required this.repositoryUrl,
  });

  final CvLayoutMode layout;
  final IconData icon;
  final String title;
  final String category;
  final String description;
  final List<String> technologies;
  final String repositoryUrl;

  Future<void> _openRepository(BuildContext context) async {
    try {
      if (await launchUrl(
        Uri.parse(repositoryUrl),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Show the address when no browser can handle the link.
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Could not open the browser. Visit $repositoryUrl'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 32, color: theme.colorScheme.secondary),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.primary),
            borderRadius: BorderRadius.circular(CvLayout.chipRadius),
          ),
          child: Text(
            category,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(title, style: theme.textTheme.headlineMedium),
      ],
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(description, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 16),
        Text('STACK', style: theme.textTheme.labelSmall),
        const SizedBox(height: 8),
        Wrap(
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
                side: BorderSide(color: theme.colorScheme.outline),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(CvLayout.chipRadius),
                ),
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
          ],
        ),
        Divider(height: 24, color: theme.colorScheme.outline),
        Semantics(
          link: true,
          child: Tooltip(
            message: 'View $title on GitHub',
            child: TextButton(
              onPressed: () => _openRepository(context),
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.primary,
                padding: const EdgeInsets.symmetric(vertical: 8),
                minimumSize: const Size(0, CvLayout.buttonMinHeight),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CvSkillIcons.forSkill('GitHub'), size: 20),
                  const SizedBox(width: 8),
                  const Flexible(child: Text('View on GitHub')),
                  const SizedBox(width: 8),
                  const Icon(Icons.north_east, size: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    return CvCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final sideBySide =
              layout != CvLayoutMode.mobile &&
              constraints.maxWidth >=
                  500 * MediaQuery.textScalerOf(context).scale(1);
          if (sideBySide) {
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: heading),
                  VerticalDivider(
                    width: 32,
                    thickness: CvLayout.borderWidth,
                    color: theme.colorScheme.outline,
                  ),
                  Expanded(flex: 2, child: details),
                ],
              ),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              heading,
              Divider(height: 24, color: theme.colorScheme.outline),
              details,
            ],
          );
        },
      ),
    );
  }
}
