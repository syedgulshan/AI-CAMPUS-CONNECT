import 'package:flutter/material.dart';

import '../resume_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => ResumePage(
    title: 'Contact Me',
    child: SingleChildScrollView(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'Let’s connect', subtitle: 'Contact details can be added here from the latest resume before sharing this portfolio.'),
        const ContactCard(icon: Icons.phone_outlined, label: 'Mobile number', value: '9603003273'),
        const SizedBox(height: 14),
        const ContactCard(icon: Icons.email_outlined, label: 'Email', value: 'syedgulshan927@gmail.com'),
        const SizedBox(height: 14),
        const ContactCard(icon: Icons.location_on_outlined, label: 'Address', value: 'lalpuramroad-2,guntur,Andhra pradesh,India'),
        const SizedBox(height: 24),
        const ContactCard(icon: Icons.code, label: 'Github', value: 'https://github.com/syedgulshan927'),
        const SizedBox(height: 14),
        const ContactCard(icon: Icons.public_outlined, label: 'LINKEDIN', value: 'https://www.linkedin.com/in/syedgulshan927/'),
        const SizedBox(height: 14),
      ]),
    )),
  );
}

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.secondaryContainer, child: Icon(icon, color: Theme.of(context).colorScheme.onSecondaryContainer)),
    title: Text(label, style: Theme.of(context).textTheme.labelLarge),
    subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(value, style: Theme.of(context).textTheme.bodyLarge)),
  ));
}
