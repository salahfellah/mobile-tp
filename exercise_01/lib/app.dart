import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'ui/dashboard/dashboard_screen.dart';

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Home Dashboard',
      theme: AppTheme.buildTheme(),
      home: const DashboardScreen(),
    );
  }
}
