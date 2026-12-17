import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interacive_cv/pages/cv_shell.dart';
import 'package:interacive_cv/pages/experience_page.dart';
import 'package:interacive_cv/themes/theme.dart';
import 'package:interacive_cv/widgets/cv_repository_link.dart';

void main() {
  for (final width in [320.0, 800.0, 1280.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('Experience navigation and layout at $width, text $scale', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            theme: CvTheme.darkTheme,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            home: const CvShell(),
          ),
        );
        await tester.tap(find.byKey(const ValueKey('navigation-1')));
        await tester.pumpAndSettle();
        expect(find.byType(ExperiencePage), findsOneWidget);
        expect(tester.takeException(), isNull);

        final page = tester.widget<ExperiencePage>(find.byType(ExperiencePage));
        final title = tester.getRect(find.text('Infrastructure & firmware'));
        final description = tester.getRect(
          find.text('Jetson setup and GPU processing pipelines.'),
        );
        if (page.layout == CvLayoutMode.wide) {
          expect(description.left, greaterThan(title.right));
          expect(description.top, closeTo(title.top, 1));
        } else {
          expect(description.top, greaterThan(title.bottom));
        }

        await tester.ensureVisible(find.text('MQTT'));
        await tester.pumpAndSettle();
        expect(find.byType(Chip), findsNWidgets(11));
        expect(find.text('DCLab / Robocon'), findsOneWidget);
        expect(find.text('Training & mentoring'), findsOneWidget);
        expect(find.text('RELATED PROJECTS'), findsOneWidget);
        final links = tester.widgetList<CvRepositoryLink>(
          find.byType(CvRepositoryLink),
        );
        expect(links.map((link) => link.url), [
          'https://github.com/c-lydia/ESP-ROS2',
          'https://github.com/c-lydia/ByteLab',
        ]);
        expect(tester.takeException(), isNull);
        final viewport = tester.getRect(find.byType(Scaffold));
        for (final element in find.byType(Chip).evaluate()) {
          final bounds = tester.getRect(find.byWidget(element.widget));
          expect(bounds.left, greaterThanOrEqualTo(viewport.left));
          expect(bounds.right, lessThanOrEqualTo(viewport.right));
        }
      });
    }
  }
}
