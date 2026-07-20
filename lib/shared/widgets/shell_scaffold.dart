import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 🏠 Shell Scaffold with Bottom Navigation
/// Provides consistent navigation across the app
class ShellScaffold extends StatefulWidget {
  final Widget child;

  const ShellScaffold({super.key, required this.child});

  @override
  State<ShellScaffold> createState() => _ShellScaffoldState();
}

class _ShellScaffoldState extends State<ShellScaffold> {
  int _currentIndex = 0;

  final List<NavigationItem> _items = [
    NavigationItem(
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      label: 'الرئيسية',
      path: '/dashboard',
    ),
    NavigationItem(
      icon: Icons.calendar_today_outlined,
      activeIcon: Icons.calendar_today,
      label: 'الجلسات',
      path: '/sessions',
    ),
    NavigationItem(
      icon: Icons.people_outline,
      activeIcon: Icons.people,
      label: 'الطلاب',
      path: '/students',
    ),
    NavigationItem(
      icon: Icons.assessment_outlined,
      activeIcon: Icons.assessment,
      label: 'التقارير',
      path: '/reports',
    ),
    NavigationItem(
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      label: 'الإعدادات',
      path: '/settings',
    ),
  ];

  void _onItemTapped(int index) {
    setState(() => _currentIndex = index);
    context.go(_items[index].path);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onItemTapped,
        backgroundColor: isDark
            ? const Color(0xFF161B22).withOpacity(0.9)
            : Colors.white.withOpacity(0.9),
        elevation: 0,
        indicatorColor: const Color(0xFFD4AF37).withOpacity(0.15),
        destinations: _items.map((item) {
          return NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.activeIcon, color: const Color(0xFFD4AF37)),
            label: item.label,
          );
        }).toList(),
      ),
    );
  }
}

class NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String path;

  NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.path,
  });
}
