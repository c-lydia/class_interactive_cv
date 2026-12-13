import 'package:flutter/material.dart';
import 'package:interacive_cv/themes/theme.dart';

class CvCard extends StatelessWidget {
  const CvCard({
    super.key,
    required this.child
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(CvLayout.cardPadding),
              child: child
            ),
            color: Theme.of(context).colorScheme.surface,
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.circular(CvLayout.cardCornerCut),
              side: BorderSide(
                width: CvLayout.borderWidth,
                color: Theme.of(context).colorScheme.outline
              ),
            ),
            elevation: 0,
            margin: EdgeInsets.zero
          )
        ),
        Positioned(
          top: 0,
          left: CvLayout.cardCornerCut,
          child: Transform(
            alignment: Alignment.topLeft,
            transform: Matrix4.skewX(-0.785),
            child: Container(
              width: 40,
              height: 6,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        )
      ],
    );
  }
}