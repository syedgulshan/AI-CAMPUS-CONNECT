import 'package:flutter/material.dart';

import '../resume_data.dart';
import '../resume_widgets.dart';

class WidgetsScreen extends StatelessWidget {
  const WidgetsScreen({super.key});

  @override
  Widget build(BuildContext context) => ResumePage(
    title: 'Skills',
    child: SingleChildScrollView(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1100),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'Technical toolkit', subtitle: 'Technologies and areas of interest represented in this portfolio.'),
        LayoutBuilder(builder: (context, constraints) {
          final width = constraints.maxWidth >= 760 ? (constraints.maxWidth - 16) / 2 : constraints.maxWidth;
          return Wrap(spacing: 16, runSpacing: 16, children: skillGroups.map((group) => SizedBox(width: width, child: SkillCard(group: group))).toList());
        }),
      ]),
    )),
  );
}

class SkillCard extends StatelessWidget {
  const SkillCard({super.key, required this.group});
  final SkillGroup group;

  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Icon(group.icon, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 10), Expanded(child: Text(group.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)))]),
      const SizedBox(height: 16),
      Wrap(spacing: 8, runSpacing: 8, children: group.skills.map((skill) => Chip(label: Text(skill))).toList()),
    ]),
  ));
}
