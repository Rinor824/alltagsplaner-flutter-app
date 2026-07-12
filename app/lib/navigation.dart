import 'package:alltagsplaner/screens/login_screen.dart';
import 'package:alltagsplaner/states/user_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../screens/home_screen.dart';
import '../screens/group_screen.dart';
import '../screens/settings_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    GroupScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final userState = context.watch<UserState>();
    if (userState.user == null) {
      return const LoginScreen();
    }
    return Scaffold(
      backgroundColor: AppColors.background,

      body: _screens[_selectedIndex],

      bottomNavigationBar: Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withValues(alpha: 0.15),
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            selectedIcon: const Icon(Icons.home_rounded),
            icon: const Icon(Icons.home_outlined),
            label: l10n.home,
          ),
          NavigationDestination(
            selectedIcon: const Icon(Icons.groups_rounded),
            icon: const Icon(Icons.groups_outlined),
            label: l10n.group,
          ),
          NavigationDestination(
            selectedIcon: const Icon(Icons.settings_rounded),
            icon: const Icon(Icons.settings_outlined),
            label: l10n.settings,
          ),
        ],
      ),
    ),
  );
  }
}
