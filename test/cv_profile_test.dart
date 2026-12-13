import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interacive_cv/themes/theme.dart';
import 'package:interacive_cv/widgets/cv_profile.dart';

void main() {
  for (final width in [320.0, 600.0, 800.0, 1040.0, 1280.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('Profile fits width $width at text scale $scale', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            theme: CvTheme.darkTheme,
            home: Scaffold(
              body: MediaQuery(
                data: MediaQueryData(textScaler: TextScaler.linear(scale)),
                child: const SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CvProfile(),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        final portrait = tester.getRect(find.byType(Image));
        final name = tester.getRect(find.text('Chheng Lydiya'));
        if (width - 40 >= 1000) {
          expect(name.top, greaterThan(portrait.bottom));
        } else {
          expect(name.left, greaterThan(portrait.right));
        }
        expect(name.right, lessThanOrEqualTo(width - 20));
      });
    }
  }
}
