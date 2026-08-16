import 'package:flutter/material.dart';

import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/responsive_screen.dart';
import 'screens/widgets_screen.dart';

void main() => runApp(const CampusConnectApp());

class CampusConnectApp extends StatelessWidget {
  const CampusConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    const colorScheme = ColorScheme.light(
      primary: Color.fromARGB(255, 77, 23, 68),
      secondary: Color.fromARGB(255, 223, 126, 223),
      surface: Color.fromARGB(255, 234, 231, 227),
    );
    return MaterialApp(
      title: 'Syed Gulshan | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        cardTheme: CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE1E7EE)),
          ),
        ),
      ),
      routes: {
        '/': (_) => const ResumeShell(),
        '/about': (_) => const ResumeShell(initialIndex: 1),
        '/skills': (_) => const ResumeShell(initialIndex: 2),
        '/qualification': (_) => const ResumeShell(initialIndex: 3),
        '/contactus': (_) => const ResumeShell(initialIndex: 4),
      },
    );
  }
}

class ResumeShell extends StatefulWidget {
  const ResumeShell({super.key, this.initialIndex = 0});
  final int initialIndex;

  @override
  State<ResumeShell> createState() => _ResumeShellState();
}

class _ResumeShellState extends State<ResumeShell> {
  late int _selectedIndex;
  static const _labels = ['Home', 'About Me', 'Skills', 'Qualification', 'Contact'];
  static const _icons = [Icons.home_outlined, Icons.person_outline, Icons.code, Icons.school_outlined, Icons.mail_outline];
  static const _profileImageAsset = 'assets/my_profile.jpeg';

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(onNavigate: _select),
      const AboutScreen(),
      const WidgetsScreen(),
      const ResponsiveScreen(),
      const ProfileScreen(),
    ];
    return LayoutBuilder(builder: (context, constraints) {
      final content = IndexedStack(index: _selectedIndex, children: pages);
      if (constraints.maxWidth >= 800) {
        return Scaffold(body: Row(children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _select,
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.fromLTRB(12, 24, 12, 28),
              child: ClipOval(
                child: Image.asset(
                  _profileImageAsset,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 56,
                    height: 56,
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: Icon(Icons.person_outline, color: Theme.of(context).colorScheme.primary),
                  ),
                ),
              ),
            ),
            destinations: List.generate(_labels.length, (index) => NavigationRailDestination(icon: Icon(_icons[index]), selectedIcon: Icon(_icons[index]), label: Text(_labels[index]))),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: content),
        ]));
      }
      return Scaffold(
        body: content,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _select,
          destinations: List.generate(_labels.length, (index) => NavigationDestination(icon: Icon(_icons[index]), label: _labels[index])),
        ),
      );
    });
  }

  void _select(int index) => setState(() => _selectedIndex = index);
}
