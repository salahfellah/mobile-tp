import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/app_state.dart';
import '../../widgets/theme_selector.dart';
import '../common/section_scaffold.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final theme = Theme.of(context);

    return SectionScaffold(
      currentRoute: routeName,
      title: 'Settings',
      subtitle: 'Edit your profile and switch the entire app theme globally.',
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile Settings',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: appState.username,
                    onChanged: appState.updateUsername,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: appState.bio,
                    minLines: 3,
                    maxLines: 4,
                    onChanged: appState.updateBio,
                    decoration: const InputDecoration(
                      labelText: 'Bio',
                      alignLabelWithHint: true,
                      prefixIcon: Icon(Icons.edit_note_rounded),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const ThemeSelector(),
        ],
      ),
    );
  }
}
