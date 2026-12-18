import 'package:flutter/material.dart';

import '../themes/theme.dart';
import '../widgets/cv_contribution_row.dart';
import '../widgets/cv_experience_card.dart';
import '../widgets/cv_repository_link.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key, required this.layout});

  final CvLayoutMode layout;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, viewport) {
        final availableHeight = viewport.hasBoundedHeight
            ? viewport.maxHeight
            : 0.0;
        final baseTheme = Theme.of(context);
        final typeScale = availableHeight == 0
            ? 1.0
            : switch (layout) {
                CvLayoutMode.mobile =>
                  (availableHeight / 800).clamp(1.0, 1.15).toDouble(),
                CvLayoutMode.laptop =>
                  (availableHeight / 650).clamp(1.0, 1.4).toDouble(),
                CvLayoutMode.wide =>
                  (availableHeight / 500).clamp(1.2, 2.0).toDouble(),
              };
        return Theme(
          data: typeScale != 1
              ? baseTheme.copyWith(
                  textTheme: baseTheme.textTheme.apply(
                    fontSizeFactor: typeScale,
                  ),
                )
              : baseTheme,
          child: Builder(
            builder: (context) => _buildPage(context, availableHeight),
          ),
        );
      },
    );
  }

  Widget _buildPage(BuildContext context, double viewportHeight) {
    final theme = Theme.of(context);
    final pagePadding = layout == CvLayoutMode.mobile
        ? CvLayout.pagePaddingMobile
        : CvLayout.pagePaddingWide;

    return SingleChildScrollView(
      key: const PageStorageKey('experience-scroll'),
      child: Padding(
        padding: EdgeInsets.all(pagePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    (viewportHeight - pagePadding - CvLayout.sectionSpacing)
                        .clamp(0.0, double.infinity)
                        .toDouble(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '02 / EXPERIENCE',
                        style: theme.textTheme.labelSmall,
                      ),
                      const SizedBox(height: 8),
                      Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(text: 'Learning by '),
                            TextSpan(
                              text: 'building.',
                              style: TextStyle(
                                color: theme.colorScheme.secondary,
                              ),
                            ),
                          ],
                        ),
                        style: theme.textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Engineering practice across edge systems and robotics.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: CvLayout.sectionSpacing),
                    ],
                  ),
                  CvExperienceCard(
                    layout: layout,
                    icon: Icons.work_outline,
                    organization: 'SAAT R&D Center',
                    category: 'INTERNSHIP',
                    role: 'Edge engineering',
                    dates: 'July 2026 – October 2026',
                    description:
                        'Developed Jetson infrastructure, GPU video-processing pipelines, '
                        'and middleware connecting IP cameras with AI web software.',
                    contributions: [
                      CvContributionRow(
                        layout: layout,
                        icon: Icons.code,
                        title: 'Infrastructure & firmware',
                        description:
                            'Jetson setup and GPU processing pipelines.',
                      ),
                      CvContributionRow(
                        layout: layout,
                        icon: Icons.camera_alt_outlined,
                        title: 'Pipeline testing',
                        description: 'Testing camera and AI integration.',
                      ),
                      CvContributionRow(
                        layout: layout,
                        icon: Icons.layers_outlined,
                        title: 'Middleware',
                        description: 'Connecting hardware and web software.',
                      ),
                    ],
                    technologies: const [
                      'NVIDIA Jetson',
                      'DeepStream',
                      'TensorRT',
                      'GStreamer',
                      'C++',
                      'Python',
                      'Docker',
                      'MQTT',
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: CvLayout.sectionSpacing),
            CvExperienceCard(
              layout: layout,
              icon: Icons.smart_toy_outlined,
              organization: 'DCLab / Robocon',
              category: 'ROBOTICS',
              role: 'Robot control & application development',
              dates: 'October 2024 – Present',
              description:
                  'Building robot control systems and Android apps, '
                  'and helping new members learn.',
              contributions: [
                CvContributionRow(
                  layout: layout,
                  icon: Icons.control_camera,
                  title: 'Omni robot',
                  description:
                      'Semi-autonomous control for an omnidirectional robot.',
                  repositoryUrl: 'https://github.com/c-lydia/omni_robot',
                ),
                CvContributionRow(
                  layout: layout,
                  icon: Icons.settings_outlined,
                  title: 'Swerve robot',
                  description:
                      'Developing the lab’s main robot control platform.',
                ),
                CvContributionRow(
                  layout: layout,
                  icon: Icons.route_outlined,
                  title: 'TS-ROS2 navigation',
                  description:
                      'Developing ROS 2 waypoint navigation and robot '
                      'control with Android–robot communication.',
                  repositoryUrl: 'https://github.com/c-lydia/TS-ROS2',
                ),
                CvContributionRow(
                  layout: layout,
                  icon: Icons.phone_android_outlined,
                  title: 'Target Setter',
                  description:
                      'Developed an Android app in Java for waypoint '
                      'planning, UDP robot commands, and odometry/status monitoring.',
                  repositoryUrl: 'https://github.com/c-lydia/Terget_Setter',
                ),
                CvContributionRow(
                  layout: layout,
                  icon: Icons.dashboard_outlined,
                  title: 'TR Controller',
                  description:
                      'Built a Flutter robot-controller UI prototype '
                      'with route selection and robot-state displays. '
                      'Live communication is not implemented yet.',
                  repositoryUrl: 'https://github.com/c-lydia/tr_controller',
                ),
                CvContributionRow(
                  layout: layout,
                  icon: Icons.groups_outlined,
                  title: 'Training & mentoring',
                  description: 'Teaching Python, ROS 2, microcontrollers, and control systems.',
                  repositoryUrl: 'https://github.com/c-lydia/dclab_docs',
                ),
              ],
              technologies: const ['ROS 2', 'C++', 'Python', 'Java', 'Flutter'],
            ),
            const SizedBox(height: CvLayout.sectionSpacing),
            Text('RELATED PROJECTS', style: theme.textTheme.labelSmall),
            const SizedBox(height: 12),
            CvRepositoryLink(
              layout: layout,
              icon: Icons.smart_toy_outlined,
              title: 'ESP-ROS2',
              description: 'A micro-ROS robot with sensor integration.',
              url: 'https://github.com/c-lydia/ESP-ROS2',
            ),
            const SizedBox(height: CvLayout.cardSpacing),
            CvRepositoryLink(
              layout: layout,
              icon: Icons.terminal_outlined,
              title: 'ByteLab',
              description: 'A Flutter workspace for firmware development.',
              url: 'https://github.com/c-lydia/ByteLab',
            ),
            if (layout == CvLayoutMode.wide) ...[
              const SizedBox(height: CvLayout.sectionSpacing),
              Divider(color: theme.colorScheme.outline),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'CODE · HARDWARE · CURIOSITY',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
