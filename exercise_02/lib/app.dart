import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/app_state.dart';
import 'theme/app_theme.dart';
import 'ui/screens/notifications_screen.dart';
import 'ui/screens/profile_screen.dart';
import 'ui/screens/settings_screen.dart';

class MultiScreenProviderApp extends StatelessWidget {
  const MultiScreenProviderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppState>(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (BuildContext context, AppState appState, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Profile Hub',
            theme: AppTheme.resolve(appState.themeMode),
            initialRoute: ProfileScreen.routeName,
            routes: {
              ProfileScreen.routeName: (_) => const ProfileScreen(),
              SettingsScreen.routeName: (_) => const SettingsScreen(),
              NotificationsScreen.routeName: (_) => const NotificationsScreen(),
            },
          );
        },
      ),
    );
  }
}
