import 'package:flutter/material.dart';

import '../themes/theme.dart';

class ProjectPage extends StatefulWidget {
  const ProjectPage({super.key, required this.layout});

  final CvLayoutMode layout;

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> {
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(
          widget.layout == CvLayoutMode.mobile
              ? CvLayout.pagePaddingMobile
              : CvLayout.pagePaddingWide,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('03 / PROJECTS', style: theme.textTheme.labelSmall),
            const SizedBox(height: 8),
            Text(
              'Ideas made tangible.',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'A selection of apps, embedded systems and robotics work.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: CvLayout.sectionSpacing),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final filter in ['All', 'Apps', 'Embedded', 'Robotics'])
                  ChoiceChip(
                    label: Text(filter),
                    selected: selectedFilter == filter,
                    showCheckmark: false,
                    selectedColor: theme.colorScheme.primary,
                    backgroundColor: theme.colorScheme.surface,
                    labelStyle: theme.textTheme.labelSmall?.copyWith(
                      color: selectedFilter == filter
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface,
                    ),
                    side: BorderSide(
                      color: selectedFilter == filter
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outline,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(CvLayout.chipRadius),
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
