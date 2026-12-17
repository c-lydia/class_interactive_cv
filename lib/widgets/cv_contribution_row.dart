import 'package:flutter/material.dart';

import '../themes/theme.dart';

class CvContributionRow extends StatelessWidget {
  const CvContributionRow({
    super.key,
    required this.layout,
    required this.icon,
    required this.title,
    required this.description,
  });

  final CvLayoutMode layout;
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mobile = layout == CvLayoutMode.mobile;
    final heading = Text(
      title,
      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    );
    final details = Text(description, style: theme.textTheme.bodyMedium);

    return Container(
      padding: EdgeInsets.all(mobile ? 12 : 8),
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
