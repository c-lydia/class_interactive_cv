import 'package:flutter/material.dart';

import '../themes/theme.dart';

class CvProfile extends StatelessWidget {
  const CvProfile({
    super.key,
    this.wideLayout,
    this.laptopLayout,
    this.portraitWidth,
    this.portraitHeight,
  });

  final bool? wideLayout;
  final bool? laptopLayout;
  final double? portraitWidth;
  final double? portraitHeight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = wideLayout ?? constraints.maxWidth >= 1000;
        final laptop = laptopLayout ?? (constraints.maxWidth >= 600 && !wide);
        final portrait = _portrait(
          context,
          wide: wide,
          size: wide
              ? (constraints.maxWidth - 8).clamp(0.0, 272.0)
              : portraitWidth ?? (laptop ? 128 : 104),
          height: portraitHeight ?? (laptop ? 144 : 120),
        );
        final details = _details(context, wide: wide);

        if (wide) {
          return Align(
            alignment: Alignment.topRight,
            child: SizedBox(
              width: 280,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [portrait, const SizedBox(height: 12), details],
              ),
            ),
          );
        }

        final row = Row(
          children: [
            portrait,
            const SizedBox(width: CvLayout.cardSpacing),
            Expanded(child: details),
          ],
        );

        if (laptop) {
          return DecoratedBox(
            decoration: ShapeDecoration(
              color: Theme.of(context).colorScheme.surface,
              shape: BeveledRectangleBorder(
                borderRadius: BorderRadius.circular(CvLayout.cardCornerCut),
                side: BorderSide(
                  width: CvLayout.borderWidth,
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
              child: row,
            ),
          );
        }
        return row;
      },
    );
  }

  Widget _details(BuildContext context, {required bool wide}) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!wide) ...[
          Text(
            'PROFILE / 01',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.secondary,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Text(
          'Chheng Lydiya',
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: wide ? 22 : 18,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Engineering Student',
          style: theme.textTheme.bodyMedium?.copyWith(fontSize: wide ? 18 : 14),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (!wide) ...[
              Icon(
                Icons.terminal_outlined,
                size: 22,
                color: theme.colorScheme.secondary,
              ),
              Container(width: 1, height: 18, color: theme.colorScheme.outline),
            ],
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    'Cambodia',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: wide ? 18 : 14,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _portrait(
    BuildContext context, {
    required bool wide,
    required double size,
    required double height,
  }) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.all(4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(CvLayout.portraitRadius),
            child: Image.asset(
              'assets/imgs/profile.jpg',
              width: size,
              height: wide ? size : height,
              fit: BoxFit.cover,
              semanticLabel: 'Portrait of Chheng Lydiya',
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
                left: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
                right: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
                right: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
                left: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
