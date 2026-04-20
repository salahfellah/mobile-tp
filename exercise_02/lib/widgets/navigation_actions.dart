import 'package:flutter/material.dart';

import '../ui/screens/notifications_screen.dart';
import '../ui/screens/profile_screen.dart';
import '../ui/screens/settings_screen.dart';

class NavigationActions extends StatelessWidget {
  const NavigationActions({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _NavIcon(
          routeName: ProfileScreen.routeName,
          currentRoute: currentRoute,
          icon: Icons.person_rounded,
          tooltip: 'Profile',
        ),
        _NavIcon(
          routeName: SettingsScreen.routeName,
          currentRoute: currentRoute,
          icon: Icons.settings_rounded,
          tooltip: 'Settings',
        ),
        _NavIcon(
          routeName: NotificationsScreen.routeName,
          currentRoute: currentRoute,
          icon: Icons.notifications_rounded,
          tooltip: 'Notifications',
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({
    required this.routeName,
    required this.currentRoute,
    required this.icon,
    required this.tooltip,
  });

  final String routeName;
  final String currentRoute;
  final IconData icon;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final isSelected = routeName == currentRoute;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: isSelected
            ? theme.colorScheme.primary.withValues(alpha: 0.12)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        child: IconButton(
          tooltip: tooltip,
          onPressed: () {
            if (!isSelected) {
              Navigator.pushReplacementNamed(context, routeName);
            }
          },
          icon: Icon(
            icon,
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
