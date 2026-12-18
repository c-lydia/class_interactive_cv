import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interacive_cv/pages/cv_shell.dart';
import 'package:interacive_cv/pages/experience_page.dart';
import 'package:interacive_cv/themes/theme.dart';
import 'package:interacive_cv/widgets/cv_repository_link.dart';
import 'package:interacive_cv/widgets/cv_experience_card.dart';
import 'package:interacive_cv/widgets/cv_contribution_row.dart';

void main() {
  for (final height in [600.0, 900.0, 1200.0]) {
    testWidgets('DCLab starts after the web opening at height $height', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(1280, height);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: CvTheme.darkTheme,
          home: const Scaffold(body: ExperiencePage(layout: CvLayoutMode.wide)),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final cards = find.byType(CvExperienceCard);
      final saat = tester.getRect(cards.at(0));
      final dclab = tester.getRect(cards.at(1));
      expect(dclab.top, greaterThanOrEqualTo(height - 1));
      // Content has a larger type scale, with compact rows instead of stretched cells.
      final title = find.text('Infrastructure & firmware');
      final nextTitle = find.text('Pipeline testing');
      expect(
        tester.getRect(nextTitle).top - tester.getRect(title).top,
        lessThan(100),
      );
      expect(dclab.top - saat.bottom, lessThan(180));
      await tester.ensureVisible(find.text('DCLab / Robocon'));
      await tester.pumpAndSettle();
      expect(
        tester.getRect(find.text('DCLab / Robocon')).top,
        lessThan(height),
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final size in [
    const Size(320, 640),
    const Size(390, 844),
    const Size(430, 932),
    const Size(600, 500),
    const Size(800, 900),
    const Size(999, 1000),
    const Size(1280, 800),
  ]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('Experience navigation and layout at $size, text $scale', (
        tester,
      ) async {
        tester.view.physicalSize = size;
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

        // The opening uses the actual body viewport, excluding pinned navigation.
        final body = tester.getRect(find.byType(ExperiencePage));
        final cards = find.byType(CvExperienceCard);
        final dclab = tester.getRect(cards.at(1));
        expect(dclab.top, greaterThanOrEqualTo(body.bottom - 1));
        final selectedNav = find.byKey(const ValueKey('navigation-1'));
        final navBeforeScroll = tester.getRect(selectedNav);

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
        expect(tester.getRect(selectedNav), navBeforeScroll);
        expect(find.byType(Chip), findsNWidgets(13));
        expect(find.text('Target Setter'), findsOneWidget);
        expect(find.text('TR Controller'), findsOneWidget);
        final contributions = tester.widgetList<CvContributionRow>(
          find.byType(CvContributionRow),
        );
        expect(
          contributions.map((row) => row.repositoryUrl).whereType<String>(),
          [
            'https://github.com/c-lydia/omni_robot',
            'https://github.com/c-lydia/TS-ROS2',
            'https://github.com/c-lydia/Terget_Setter',
            'https://github.com/c-lydia/tr_controller',
            'https://github.com/c-lydia/dclab_docs',
          ],
        );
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
