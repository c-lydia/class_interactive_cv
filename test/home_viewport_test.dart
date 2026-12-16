import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interacive_cv/pages/home_page.dart';
import 'package:interacive_cv/pages/cv_shell.dart';
import 'package:interacive_cv/themes/theme.dart';
import 'package:interacive_cv/widgets/cv_card.dart';
import 'package:interacive_cv/widgets/cv_profile.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    for (final font in ['UbuntuSans', 'UbuntuSansMono']) {
      final family = font == 'UbuntuSans' ? 'Ubuntu Sans' : 'Ubuntu Sans Mono';
      await (FontLoader(
        family,
      )..addFont(rootBundle.load('assets/fonts/$font.ttf'))).load();
    }
  });
  for (final scenario in [
    (CvLayoutMode.mobile, const Size(390, 844)),
    (CvLayoutMode.mobile, const Size(412, 915)),
    (CvLayoutMode.mobile, const Size(540, 1000)),
    (CvLayoutMode.laptop, const Size(800, 800)),
    (CvLayoutMode.laptop, const Size(900, 900)),
    (CvLayoutMode.laptop, const Size(900, 1000)),
    (CvLayoutMode.wide, const Size(1200, 900)),
  ]) {
    testWidgets('Home opening proportions at ${scenario.$2}', (tester) async {
      tester.view.physicalSize = scenario.$2;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(theme: CvTheme.darkTheme, home: const CvShell()),
      );
      await tester.pumpAndSettle();

      final education = find.ancestor(
        of: find.text('EDUCATION'),
        matching: find.byType(CvCard),
      );
      final about = find.ancestor(
        of: find.text('ABOUT ME'),
        matching: find.byType(CvCard),
      );
      final profile = find.byType(CvProfile);
      final heroBottom = [
        tester.getBottomLeft(profile).dy,
        tester.getBottomLeft(find.widgetWithText(OutlinedButton, 'Contact')).dy,
      ].reduce((a, b) => a > b ? a : b);
      final aboutGap = tester.getTopLeft(about).dy - heroBottom;
      final educationGap =
          tester.getTopLeft(education).dy - tester.getBottomLeft(about).dy;
      expect(aboutGap, inInclusiveRange(31.9, 100));
      expect(educationGap, closeTo(aboutGap, 0.1));
      if (scenario.$1 != CvLayoutMode.wide) {
        final viewportBottom = tester.getBottomLeft(find.byType(HomePage)).dy;
        // Education intersects the bottom of the opening viewport; the toolkit
        // requires scrolling. Test inside the shell to account for navigation.
        expect(
          tester.getTopLeft(education).dy,
          inInclusiveRange(viewportBottom - 180, viewportBottom),
        );
        expect(
          tester.getBottomLeft(education).dy,
          greaterThanOrEqualTo(viewportBottom - 0.1),
        );
        expect(
          tester.getTopLeft(find.text('TECHNICAL TOOLKIT')).dy,
          greaterThan(viewportBottom),
        );
      } else {
        expect(aboutGap, closeTo(CvLayout.sectionSpacing, 0.1));
      }
      final educationBeforeScroll = tester.getTopLeft(education).dy;
      expect(tester.takeException(), isNull);

      await tester.drag(
        find.byKey(const PageStorageKey('home-scroll')),
        const Offset(0, -500),
      );
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(education).dy, lessThan(educationBeforeScroll));
      expect(tester.takeException(), isNull);
    });
  }
}
