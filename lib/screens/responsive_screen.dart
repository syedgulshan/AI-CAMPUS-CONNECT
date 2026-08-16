import 'package:flutter/material.dart';

import '../resume_data.dart';
import '../resume_widgets.dart';

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) => ResumePage(
    title: 'Qualification',
    child: SingleChildScrollView(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 900),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'Education journey', subtitle: 'A concise overview of my academic path.'),
        ...List.generate(education.length, (index) => EducationCard(item: education[index], isLast: index == education.length - 1)),
      ]),
    )),
  );
}

class EducationCard extends StatelessWidget {
  const EducationCard({super.key, required this.item, required this.isLast});
  final Education item;
  final bool isLast;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    SizedBox(width: 44, child: Column(children: [
      CircleAvatar(radius: 18, backgroundColor: item.current ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.secondaryContainer, child: Icon(Icons.school_outlined, size: 19, color: item.current ? Colors.white : Theme.of(context).colorScheme.onSecondaryContainer)),
      if (!isLast) Expanded(child: Container(width: 2, color: Theme.of(context).colorScheme.outlineVariant)),
    ])),
    Expanded(child: Padding(padding: const EdgeInsets.only(bottom: 20, left: 8), child: Card(child: Padding(
      padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (item.current) const Align(alignment: Alignment.centerRight, child: Chip(label: Text('Current'))),
        Text(item.level, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8), Text(item.institution, style: Theme.of(context).textTheme.titleSmall), const SizedBox(height: 8), Text(item.detail),
      ]),
    )))),
  ]));
}
