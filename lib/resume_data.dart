import 'package:flutter/material.dart';

class ResumeData {
  const ResumeData({required this.name, required this.title, required this.introduction});
  final String name;
  final String title;
  final String introduction;
}

class SkillGroup {
  const SkillGroup(this.name, this.icon, this.skills);
  final String name;
  final IconData icon;
  final List<String> skills;
}

class Education {
  const Education({required this.level, required this.institution, required this.detail, this.current = false});
  final String level;
  final String institution;
  final String detail;
  final bool current;
}

const resume = ResumeData(
  name: 'SYED GULSHAN',
  title: 'B.Tech AI & Data Science Student | AI/DS Enthusiast | DATA ANALYST',
  introduction: 'Motivated AI & Data Science student interested in building practical applications with artificial intelligence, web technologies, and Flutter. Focused on continuous learning and using technology to solve real-world problems.',
);

const skillGroups = [
  SkillGroup('Programming Languages', Icons.terminal, ['Python', 'Java', 'JavaScript', 'SQL', 'Dart']),
  SkillGroup('Web Development', Icons.language, ['HTML', 'CSS', 'JavaScript', 'React.js', 'Vite']),
  SkillGroup('Backend', Icons.dns_outlined, ['Python', 'Flask', 'FastAPI', 'REST APIs']),
  SkillGroup('AI / Machine Learning', Icons.psychology_outlined, ['Generative AI', 'Machine Learning', 'Natural Language Processing', 'Prompt Engineering', 'API Integration']),
  SkillGroup('Databases', Icons.storage_outlined, ['MySQL', 'SQLite', 'Firebase']),
  SkillGroup('Mobile Development', Icons.phone_android_outlined, ['Flutter', 'Dart']),
  SkillGroup('Tools & Technologies', Icons.handyman_outlined, ['Git', 'GitHub', 'VS Code', 'Postman']),
];

const education = [
  Education(level: '10th / SSC', institution: 'School details can be added', detail: 'Marks and year can be added from the resume.'),
  Education(level: 'Intermediate / 12th', institution: 'College details can be added', detail: 'Marks and year can be added from the resume.'),
  Education(level: 'Bachelor of Technology (B.Tech)', institution: "Malineni Lakshmaiah Women's Engineering College", detail: 'Artificial Intelligence & Data Science (AIDS) · Currently pursuing', current: true),
];
