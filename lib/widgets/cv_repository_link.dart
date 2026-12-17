import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../themes/theme.dart';
import '../themes/skill_icons.dart';

class CvRepositoryLink extends StatelessWidget {
  const CvRepositoryLink({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.url,
    required this.layout,
  });

  final IconData icon;
  final String title;
  final String description;
  final String url;
  final CvLayoutMode layout;

  Future<void> _open(BuildContext context) async {
    try {
      if (await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Offer a readable address if no browser is available.
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open the browser. Visit $url')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      link: true,
      child: Tooltip(
        message: 'View $title on GitHub',
        child: OutlinedButton(
          onPressed: () => _open(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: theme.colorScheme.onSurface,
            backgroundColor: theme.colorScheme.surface,
            padding: const EdgeInsets.all(16),
            side: BorderSide(color: theme.colorScheme.outline),
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.circular(CvLayout.cardCornerCut),
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 28, color: theme.colorScheme.secondary),
              const SizedBox(width: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final heading = Text(
                      title,
                      style: theme.textTheme.titleMedium,
                    );
                    final details = Text(
                      description,
                      style: theme.textTheme.bodyMedium,
                    );
                    final githubLabel = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          CvSkillIcons.forSkill('GitHub'),
                          size: 16,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            'View on GitHub',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    );
                    if (layout == CvLayoutMode.wide &&
                        constraints.maxWidth >=
                            480 * MediaQuery.textScalerOf(context).scale(1)) {
                      return Row(
                        children: [
                          Expanded(child: heading),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                details,
                                const SizedBox(height: 8),
                                githubLabel,
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        heading,
                        const SizedBox(height: 4),
                        details,
                        const SizedBox(height: 8),
                        githubLabel,
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.north_east,
                size: 20,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
