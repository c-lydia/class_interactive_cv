import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../themes/skill_icons.dart';
import '../themes/theme.dart';

class CvContributionRow extends StatelessWidget {
  const CvContributionRow({
    super.key,
    required this.layout,
    required this.icon,
    required this.title,
    required this.description,
    this.repositoryUrl,
  });

  final CvLayoutMode layout;
  final IconData icon;
  final String title;
  final String description;
  final String? repositoryUrl;

  Future<void> _openRepository(BuildContext context) async {
    final url = repositoryUrl;
    if (url == null) return;
    try {
      if (await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Keep the address available when a browser cannot be opened.
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open the browser. Visit $url')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mobile = layout == CvLayoutMode.mobile;
    final heading = Text(
      title,
      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    );
    final descriptionText = Text(
      description,
      style: theme.textTheme.bodyMedium,
    );
    final details = repositoryUrl == null
        ? descriptionText
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              descriptionText,
              const SizedBox(height: 4),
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
                      textStyle: theme.textTheme.labelSmall,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CvSkillIcons.forSkill('GitHub'), size: 16),
                        const SizedBox(width: 6),
                        const Flexible(child: Text('View on GitHub')),
                        const SizedBox(width: 6),
                        const Icon(Icons.north_east, size: 14),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );

    return Container(
      padding: layout == CvLayoutMode.wide
          ? const EdgeInsets.symmetric(horizontal: 12, vertical: 16)
          : EdgeInsets.all(mobile ? 12 : 8),
      decoration: mobile
          ? ShapeDecoration(
              color: theme.colorScheme.surface,
              shape: BeveledRectangleBorder(
                borderRadius: BorderRadius.circular(6),
                side: BorderSide(color: theme.colorScheme.outline),
              ),
            )
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            mobile
                ? icon
                : layout == CvLayoutMode.wide
                ? Icons.chevron_right
                : Icons.square,
            size: mobile
                ? 24
                : layout == CvLayoutMode.wide
                ? 20
                : 10,
            color: theme.colorScheme.secondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Keep enlarged text readable even in a wide window.
                final inline =
                    layout == CvLayoutMode.wide &&
                    constraints.maxWidth >=
                        480 * MediaQuery.textScalerOf(context).scale(1);
                if (inline) {
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: heading),
                        VerticalDivider(
                          width: 24,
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
                  children: [heading, const SizedBox(height: 4), details],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
