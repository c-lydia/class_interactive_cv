import 'package:flutter/material.dart';

import '../themes/theme.dart';
import '../widgets/cv_navigation_item.dart';
import 'home_page.dart';
import 'experience_page.dart';
import 'project_page.dart';

class CvShell extends StatefulWidget {
  const CvShell({super.key});

  @override
  State<CvShell> createState() => _CvShellState();
}

class _CvShellState extends State<CvShell> {
  int selectedIndex = 0;

  static const labels = ['Home', 'Experience', 'Projects', 'Contact'];
  static const icons = [
    Icons.home_outlined,
    Icons.work_outline,
    Icons.code,
    Icons.mail_outline,
  ];

  Widget _navigationItem(int index, CvLayoutMode layout) {
    return CvNavigationItem(
      key: ValueKey('navigation-$index'),
      label: labels[index],
      icon: icons[index],
      index: index,
      selected: selectedIndex == index,
      layout: layout,
      onPressed: () {
        setState(() {
          selectedIndex = index;
        });
      },
    );
  }

  Widget _brand(BuildContext context) {
    return Text('c-lydia / CV', style: Theme.of(context).textTheme.titleMedium);
  }

  Widget _header(BuildContext context, CvLayoutMode layout) {
    final wide = layout == CvLayoutMode.wide;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: CvLayout.contentMaxWidth + 2 * CvLayout.pagePaddingWide,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: wide
                  ? CvLayout.pagePaddingWide
                  : CvLayout.pagePaddingMobile,
              vertical: 8,
            ),
            child: Row(
              children: [
                Expanded(child: _brand(context)),
                if (wide)
                  for (var index = 0; index < labels.length; index++)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: _navigationItem(index, layout),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sidebar(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              child: _brand(context),
            ),
            const SizedBox(height: 12),
            for (var index = 0; index < labels.length; index++)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: _navigationItem(index, CvLayoutMode.laptop),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width =
            constraints.maxWidth / MediaQuery.textScalerOf(context).scale(1);
        final layout = width < 600
            ? CvLayoutMode.mobile
            : width < 1000
            ? CvLayoutMode.laptop
            : CvLayoutMode.wide;

        final content = Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: CvLayout.contentMaxWidth + 2 * CvLayout.pagePaddingWide,
            ),
            child: selectedIndex == 1
                ? ExperiencePage(layout: layout)
                : selectedIndex == 2
                  ? ProjectPage(layout: layout)
                  : HomePage(
                    layout: layout,
                    onNavigate: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),
          ),
        );

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                if (layout != CvLayoutMode.laptop) _header(context, layout),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (layout == CvLayoutMode.laptop) _sidebar(context),
                      Expanded(child: content),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: layout == CvLayoutMode.mobile
              ? DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        for (var index = 0; index < labels.length; index++)
                          Expanded(child: _navigationItem(index, layout)),
                      ],
                    ),
                  ),
                )
              : null,
        );
      },
    );
  }
}
