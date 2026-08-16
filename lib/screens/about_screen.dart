import 'package:flutter/material.dart';

import '../resume_widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _items = [
    (Icons.school_outlined, 'Education', 'B.Tech student in Artificial Intelligence & Data Science.'),
    (Icons.psychology_outlined, 'Technical interests', 'Artificial intelligence, machine learning, web development, and Flutter.'),
    (Icons.work_outline, 'Career interests', 'Building practical, user-focused technology solutions.'),
    (Icons.auto_awesome_outlined, 'Key strengths', 'Curious, adaptable, and committed to continuous learning.'),
  ];

  @override
  Widget build(BuildContext context) => ResumePage(
        title: 'About Me',
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(
                  title: 'A focused learner and builder',
                  subtitle: 'An overview of my education, professional interests, and approach to technology.',
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth >= 680
                        ? (constraints.maxWidth - 16) / 2
                        : constraints.maxWidth;
                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: _items.map((item) {
                        return SizedBox(
                          width: width,
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(item.$1, color: Theme.of(context).colorScheme.primary),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(item.$2, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                                        const SizedBox(height: 6),
                                        Text(item.$3),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
}
