import 'package:flutter/material.dart';

import '../themes/theme.dart';

class CvNavigationItem extends StatelessWidget {
  const CvNavigationItem({
    super.key,
    required this.label,
    required this.icon,
    required this.index,
    required this.selected,
    required this.layout,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final int index;
  final bool selected;
  final CvLayoutMode layout;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final mobile = layout == CvLayoutMode.mobile;
    final sidebar = layout == CvLayoutMode.laptop;
    final selectedBackground = theme.brightness == Brightness.dark
        ? DarkCvColors.selectedNavBackground
        : LightCvColors.selectedNavBackground;

    return Semantics(
      selected: selected,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: selected ? colors.primary : colors.onSurface,
          backgroundColor: selected && !mobile
              ? selectedBackground
              : Colors.transparent,
          minimumSize: const Size(0, CvLayout.buttonMinHeight),
          padding: EdgeInsets.symmetric(
            horizontal: mobile ? 4 : 10,
            vertical: mobile ? 8 : 6,
          ),
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.circular(mobile ? 0 : 4),
            side: BorderSide(
              color: selected && !mobile ? colors.primary : Colors.transparent,
            ),
          ),
          textStyle: theme.textTheme.bodyMedium,
        ),
        child: mobile
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 20),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 36,
                    height: 2,
                    color: selected ? colors.primary : Colors.transparent,
                  ),
                ],
              )
            : Row(
                mainAxisSize: sidebar ? MainAxisSize.max : MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 14,
                    child: selected
                        ? const Icon(Icons.play_arrow, size: 14)
                        : null,
                  ),
                  if (sidebar) ...[
                    Icon(icon, size: 18),
                    const SizedBox(width: 10),
                    Text(
                      '${index + 1}'.padLeft(2, '0'),
                      style: theme.textTheme.labelSmall,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(label)),
                  ] else
                    Text(label),
                ],
              ),
      ),
    );
  }
}
