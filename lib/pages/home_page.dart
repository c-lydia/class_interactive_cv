import 'package:flutter/material.dart';
import 'package:interacive_cv/widgets/cv_button.dart';

import '../themes/theme.dart';
import '../widgets/cv_card.dart';
import '../widgets/cv_profile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.layout});

  final CvLayoutMode layout;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      key: const PageStorageKey('home-scroll'),
      child: Padding(
        padding: EdgeInsets.all(
          layout == CvLayoutMode.mobile
              ? CvLayout.pagePaddingMobile
              : CvLayout.pagePaddingWide,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Builder(
              builder: (context) {
                final wide = layout == CvLayoutMode.wide;
                final introduction = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Small ideas.',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    Text(
                      'Working systems.',
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Building across software, hardware and robotics.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        CvButton(
                          child: const Text('View Projects'),
                          onPressed: () {},
                        ),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(
                              0,
                              CvLayout.buttonMinHeight,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                CvLayout.buttonCornerCut,
                              ),
                            ),
                          ),
                          child: const Text('Contact'),
                        ),
                      ],
                    ),
                  ],
                );

                if (wide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: introduction),
                      const SizedBox(width: CvLayout.sectionSpacing),
                      const SizedBox(
                        width: 200,
                        child: CvProfile(wideLayout: true),
                      ),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (layout == CvLayoutMode.laptop) ...[
                      introduction,
                      const SizedBox(height: CvLayout.sectionSpacing),
                      const CvProfile(wideLayout: false, laptopLayout: true),
                    ] else ...[
                      const CvProfile(wideLayout: false, laptopLayout: false),
                      const SizedBox(height: CvLayout.sectionSpacing),
                      introduction,
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            CvCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ABOUT ME',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "I'm Lydiya, an engineering student in Cambodia. I build across software, hardware, and the spaces where they meet",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: CvLayout.sectionSpacing),
            CvCard(
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Icon(
                        Icons.school_outlined,
                        size: 28,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(width: CvLayout.cardSpacing),
                    Container(
                      width: 1,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(width: CvLayout.cardSpacing),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EDUCATION',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Institute of Technology Cambodia',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Network and Telecommunication Engineering',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: CvLayout.sectionSpacing),
            Text(
              'TECHNICAL TOOLKIT',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            SizedBox(height: 8),
            CvCard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final wide =
                      constraints.maxWidth >=
                      560 * MediaQuery.textScalerOf(context).scale(1);
                  final title = Text(
                    'Programming',
                    style: Theme.of(context).textTheme.bodyLarge,
                  );
                  final chips = Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final label in [
                        'C/C++',
                        'Python',
                        'Dart',
                        'Java',
                        'JavaScript',
                        'Bash',
                      ])
                        Chip(
                          label: Text(label),
                          labelStyle: Theme.of(context).textTheme.labelSmall,
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .surface,
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              CvLayout.chipRadius,
                            ),
                          ),
                        ),
                    ],
                  );

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Center(child: Icon(Icons.code)),
                        const SizedBox(width: CvLayout.cardSpacing),
                        Container(
                          width: 1,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(width: CvLayout.cardSpacing),
                        Expanded(
                          child: wide
                              ? Row(
                                  children: [
                                    title,
                                    const SizedBox(width: CvLayout.cardSpacing),
                                    Expanded(child: chips),
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    title,
                                    const SizedBox(height: 8),
                                    chips,
                                  ],
                                ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
