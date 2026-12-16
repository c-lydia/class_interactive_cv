import 'package:flutter/material.dart';
import 'package:interacive_cv/widgets/cv_button.dart';

import '../themes/theme.dart';
import '../widgets/cv_card.dart';
import '../widgets/cv_profile.dart';
import '../widgets/cv_skill_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.layout, required this.onNavigate});

  final CvLayoutMode layout;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final pagePadding = layout == CvLayoutMode.mobile
        ? CvLayout.pagePaddingMobile
        : CvLayout.pagePaddingWide;
    return LayoutBuilder(
      builder: (context, viewport) {
        final mobile = layout == CvLayoutMode.mobile;
        final wideLayout = layout == CvLayoutMode.wide;
        final growth = viewport.hasBoundedHeight && !wideLayout
            ? ((viewport.maxHeight - 600) / (mobile ? 200 : 300)).clamp(
                0.0,
                1.0,
              )
            : 0.0;
        final openingSpacing = CvLayout.sectionSpacing + 16 * growth;
        final compactHeadingSize =
            (mobile ? 32.0 : 40.0) + (mobile ? 8 : 12) * growth;
        final compactBodySize = 16.0 + 2 * growth;
        final portraitHeight =
            (mobile ? 120.0 : 144.0) + (mobile ? 60 : 76) * growth;
        final portraitWidth = portraitHeight * (mobile ? 104 / 120 : 128 / 144);
        final contentWidth = viewport.maxWidth - 2 * pagePadding;
        final wide = layout == CvLayoutMode.wide;
        final headingStyle = Theme.of(context).textTheme.headlineLarge
            ?.copyWith(
              fontSize: wide
                  ? (contentWidth * 0.057).clamp(48.0, 64.0)
                  : compactHeadingSize,
              height: 1.1,
            );
        final introduction = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Small ideas.', style: headingStyle),
            Text(
              'Working systems.',
              style: headingStyle?.copyWith(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            SizedBox(height: wide ? 20 : 8 + 8 * growth),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: wide ? 520 : double.infinity,
              ),
              child: Text(
                'Building across software, hardware and robotics.',
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(fontSize: wide ? 22 : compactBodySize),
              ),
            ),
            SizedBox(height: wide ? 24 : 16 + 8 * growth),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                CvButton(
                  onPressed: () => onNavigate(2),
                  child: const Text('View Projects'),
                ),
                OutlinedButton(
                  onPressed: () => onNavigate(3),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, CvLayout.buttonMinHeight),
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

        final profile = CvProfile(
          wideLayout: false,
          laptopLayout: !mobile,
          portraitWidth: portraitWidth,
          portraitHeight: portraitHeight,
        );
        final opening = <Widget>[
          if (wideLayout)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: introduction),
                const SizedBox(width: CvLayout.sectionSpacing),
                SizedBox(
                  width: (contentWidth * 0.26).clamp(220.0, 280.0),
                  child: const CvProfile(wideLayout: true),
                ),
              ],
            )
          else if (mobile) ...[
            profile,
            introduction,
          ] else ...[
            introduction,
            profile,
          ],
          CvCard(
            child: Row(
              children: [
                if (layout != CvLayoutMode.mobile) ...[
                  Icon(
                    layout == CvLayoutMode.laptop
                        ? Icons.person_outline
                        : Icons.keyboard_arrow_right,
                    size: 32,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(width: CvLayout.cardSpacing),
                ],
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ABOUT ME',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "I'm Lydiya, an engineering student in Cambodia. I build across software, hardware, and the spaces where they meet",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  fontSize: layout == CvLayoutMode.wide
                                      ? 18
                                      : compactBodySize,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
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
        ];

        final toolkit = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'TECHNICAL TOOLKIT',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.code,
              title: 'Programming',
              skills: [
                'C',
                'C++',
                'Python',
                'Java',
                'JavaScript',
                'TypeScript',
                'Dart',
                'Bash',
                'SQL',
              ],
            ),
            const SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.memory,
              title: 'Robotics & embedded',
              skills: [
                'ESP32',
                'STM32',
                'ESP-IDF',
                'FreeRTOS',
                'ROS 2',
                'micro-ROS',
                'Gazebo',
                'PlatformIO',
                'VESC',
                'KiCad',
                'Motor control',
                'Kinematics',
                'Odometry',
                'IMU',
                'PWM',
                'Embedded Linux',
              ],
            ),
            const SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.visibility_outlined,
              title: 'Computer Vision & AI',
              skills: [
                'OpenCV',
                'CUDA',
                'GStreamer',
                'Ollama',
                'Computer vision',
                'Object detection',
                'Visual odometry',
                'Kalman filtering',
                'Sensor fusion',
                'GPU inference',
                'Local AI',
                'RAG',
              ],
            ),
            const SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.hub_outlined,
              title: 'Networking & IoT',
              skills: [
                'TCP/IP',
                'UDP',
                'CAN',
                'MQTT',
                'CoAP',
                'Firebase',
                'IoT',
                'Wireless networking',
                'Device protocols',
                'Distributed systems',
              ],
            ),
            const SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.layers_outlined,
              title: 'Frameworks & libraries',
              skills: ['Flutter', 'React Native', 'FastAPI'],
            ),
            const SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.build_outlined,
              title: 'Tools',
              skills: [
                'Linux',
                'Git',
                'GitHub',
                'Docker',
                'Docker Compose',
                'CMake',
                'GDB',
                'Neovim',
                'Zsh',
                'SSH',
                'GNU Screen',
              ],
            ),
            const SizedBox(height: 8),
            const CvSkillCard(
              icon: Icons.computer_outlined,
              title: 'Operating systems',
              skills: ['Ubuntu', 'Arch Linux', 'Android'],
            ),
          ],
        );

        final saatCard = CvCard(
          child: Row(
            children: [
              Icon(
                Icons.work_outline,
                color: Theme.of(context).colorScheme.secondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SAAT R&D CENTER',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Edge Engineering and AI pipeline',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.arrow_forward,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
        );

        final dclabCard = CvCard(
          child: Row(
            children: [
              Icon(
                Icons.smart_toy_outlined,
                color: Theme.of(context).colorScheme.secondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DCLab, Robocon',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Robot Control System and Mobile Application Development',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.arrow_forward,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
        );

        final labSection = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('FROM THE LAB', style: Theme.of(context).textTheme.labelSmall),
            const SizedBox(height: 8),

            if (layout == CvLayoutMode.wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: saatCard),
                  const SizedBox(width: CvLayout.cardSpacing),
                  Expanded(child: dclabCard),
                ],
              )
            else ...[
              saatCard,
              const SizedBox(height: 8),
              dclabCard,
            ],

            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => onNavigate(1),
                label: const Text('Explore Experience'),
                icon: const Icon(Icons.arrow_forward, size: 18),
                iconAlignment: IconAlignment.start,
              ),
            ),
          ],
        );

        return SingleChildScrollView(
          key: const PageStorageKey('home-scroll'),
          child: Padding(
            padding: EdgeInsets.all(pagePadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: !wideLayout && viewport.hasBoundedHeight
                        ? (viewport.maxHeight - pagePadding).clamp(
                            0.0,
                            double.infinity,
                          )
                        : 0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (var index = 0; index < opening.length; index++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: index == opening.length - 1
                                ? 0
                                : openingSpacing,
                          ),
                          child: opening[index],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: CvLayout.sectionSpacing),
                layout == CvLayoutMode.laptop
                    ? CvCard(child: toolkit)
                    : toolkit,
                const SizedBox(height: CvLayout.sectionSpacing),
                layout == CvLayoutMode.laptop
                    ? CvCard(child: labSection)
                    : labSection,
                const SizedBox(height: CvLayout.sectionSpacing),
                CvCard(
                  child: SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 16,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: layout == CvLayoutMode.mobile
                              ? double.infinity
                              : null,
                          child: Text(
                            "See What I've Built",
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        CvButton(
                          onPressed: () => onNavigate(2),
                          child: const Text('View Projects'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
