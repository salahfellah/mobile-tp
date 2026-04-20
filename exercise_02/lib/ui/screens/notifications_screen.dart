import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/app_state.dart';
import '../common/section_scaffold.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const routeName = '/notifications';

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final theme = Theme.of(context);
    final notifications = <String>[
      'Welcome ${appState.username.split(' ').first}, your profile is synced.',
      'Theme mode is currently set to ${appState.themeMode.label}.',
      'Your latest bio edits are visible on the profile screen instantly.',
    ];

    return SectionScaffold(
      currentRoute: routeName,
      title: 'Notifications',
      subtitle: 'Simple cross-screen updates powered by one shared provider.',
      child: Column(
        children: [
          for (final message in notifications) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(18),
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primary.withValues(
                    alpha: 0.14,
                  ),
                  child: Icon(
                    Icons.notifications_active_rounded,
                    color: theme.colorScheme.primary,
                  ),
                ),
                title: Text(
                  message,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text('Just now'),
                ),
              ),
            ),
            if (message != notifications.last) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
