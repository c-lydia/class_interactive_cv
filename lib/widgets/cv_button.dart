import 'package:flutter/material.dart';
import '../themes/theme.dart';

class CvButton extends StatelessWidget {
  const CvButton({
    super.key,
    required this.child,
    required this.onPressed
  });

  final Widget child;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: child,
      style: FilledButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        minimumSize: const Size(0, CvLayout.buttonMinHeight),
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12
        ),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(CvLayout.buttonCornerCut)
        ),
        elevation: 0
      ),
    );
  }
}