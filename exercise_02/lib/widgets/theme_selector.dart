import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_theme_mode.dart';
import '../provider/app_state.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Theme',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            SegmentedButton<AppThemeMode>(
              multiSelectionEnabled: false,
              showSelectedIcon: false,
              segments: AppThemeMode.values
                  .map(
                    (AppThemeMode themeMode) => ButtonSegment<AppThemeMode>(
                      value: themeMode,
                      label: Text(themeMode.label),
                    ),
                  )
                  .toList(),
              selected: <AppThemeMode>{appState.themeMode},
              onSelectionChanged: (Set<AppThemeMode> selection) {
                appState.updateTheme(selection.first);
              },
            ),
          ],
        ),
      ),
    );
  }
}
