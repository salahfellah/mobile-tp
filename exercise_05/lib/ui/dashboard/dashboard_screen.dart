import 'package:flutter/material.dart';

import '../../models/vault_user.dart';
import '../../widgets/info_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.user});

  final VaultUser user;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Vault Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Access granted',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user.email,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Repository-simulated profile data is now available on the dashboard.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            InfoCard(
              title: 'User ID',
              value: user.id,
              icon: Icons.badge_outlined,
            ),
            const SizedBox(height: 12),
            InfoCard(
              title: 'Role',
              value: user.role,
              icon: Icons.verified_user_outlined,
            ),
            const SizedBox(height: 12),
            InfoCard(
              title: 'Join Date',
              value: localizations.formatFullDate(user.joinDate),
              icon: Icons.calendar_today_rounded,
            ),
          ],
        ),
      ),
    );
  }
}
