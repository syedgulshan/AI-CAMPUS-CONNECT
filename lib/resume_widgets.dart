import 'package:flutter/material.dart';

class ResumePage extends StatelessWidget {
  const ResumePage({super.key, required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(child: Padding(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 24),
      Expanded(child: child),
    ]),
  ));
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
    const SizedBox(height: 6),
    Text(subtitle, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black54)),
    const SizedBox(height: 20),
  ]);
}

class ResumeButton extends StatelessWidget {
  const ResumeButton({super.key, required this.label, required this.icon, required this.onPressed, this.outlined = false});
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool outlined;

  @override
  Widget build(BuildContext context) => outlined
      ? OutlinedButton.icon(onPressed: onPressed, icon: Icon(icon), label: Text(label))
      : FilledButton.icon(onPressed: onPressed, icon: Icon(icon), label: Text(label));
}
