import 'package:flutter/material.dart';

import '../resume_data.dart';
import '../resume_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  static const _profileImageAsset = 'assets/my_profile.jpeg';

  @override
  Widget build(BuildContext context) => ResumePage(
        title: 'Portfolio',
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Card(child: Padding(
              padding: const EdgeInsets.all(32),
              child: LayoutBuilder(builder: (context, constraints) {
                final identity = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ClipOval(
                    child: Image.asset(
                      _profileImageAsset,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 110,
                        height: 110,
                        color: Theme.of(context).colorScheme.primaryContainer,
                        child: Icon(Icons.person_outline, size: 42, color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(resume.name, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Text(resume.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.secondary)),
                ]);
                final introduction = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(resume.introduction, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6)),
                  const SizedBox(height: 28),
                  Wrap(spacing: 12, runSpacing: 12, children: [
                    ResumeButton(label: 'View Skills', icon: Icons.code, onPressed: () => onNavigate(2)),
                    ResumeButton(label: 'Contact Me', icon: Icons.mail_outline, outlined: true, onPressed: () => onNavigate(4)),
                  ]),
                ]);
                return constraints.maxWidth < 650
                    ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [identity, const SizedBox(height: 32), introduction])
                    : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: identity), const SizedBox(width: 48), Expanded(flex: 2, child: introduction)]);
              }),
            )),
          ),
        ),
      );
}
