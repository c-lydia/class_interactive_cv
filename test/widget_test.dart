import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interacive_cv/pages/cv_shell.dart';
import 'package:interacive_cv/pages/home_page.dart';
import 'package:interacive_cv/themes/theme.dart';
import 'package:interacive_cv/widgets/cv_navigation_item.dart';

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
  for (final width in [320.0, 599.0, 600.0, 999.0, 1000.0, 1280.0]) {
    for (final dark in [false, true]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('Navigation at $width, dark=$dark, text=$scale', (
          tester,
        ) async {
          tester.view.physicalSize = Size(width, 800);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            MaterialApp(
              theme: dark ? CvTheme.darkTheme : CvTheme.lightTheme,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(scale)),
                child: child!,
              ),
              home: const CvShell(),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(find.byType(Scaffold), findsOneWidget);
          expect(find.text('c-lydia / CV'), findsOneWidget);
          expect(find.byType(CvNavigationItem), findsNWidgets(4));

          final home = tester.widget<HomePage>(find.byType(HomePage));
          final navigation = tester.widget<CvNavigationItem>(
            find.byKey(const ValueKey('navigation-0')),
          );
          expect(home.layout, navigation.layout);
          final intro = tester.getRect(find.text('Small ideas.'));
          final portrait = tester.getRect(find.byType(Image));
          switch (home.layout) {
            case CvLayoutMode.mobile:
              expect(intro.top, greaterThan(portrait.bottom));
            case CvLayoutMode.laptop:
              expect(intro.top, lessThan(portrait.top));
            case CvLayoutMode.wide:
              expect(intro.right, lessThan(portrait.left));
          }

          final contact = find.byKey(const ValueKey('navigation-3'));
          await tester.tap(contact);
          await tester.pumpAndSettle();
          expect(tester.widget<CvNavigationItem>(contact).selected, isTrue);
          expect(tester.takeException(), isNull);

          final before = tester.getRect(contact);
          final scroll = find.descendant(
            of: find.byType(HomePage),
            matching: find.byType(SingleChildScrollView),
          );
          await tester.drag(scroll, const Offset(0, -350));
          await tester.pumpAndSettle();
          expect(tester.getRect(contact), before);
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
