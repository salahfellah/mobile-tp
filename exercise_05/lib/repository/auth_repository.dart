import 'dart:async';

import '../models/vault_user.dart';

class AuthRepository {
  Future<VaultUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 2));

    final normalizedEmail = email.trim().toLowerCase();
    final role = normalizedEmail.contains('admin')
        ? 'Administrator'
        : 'Analyst';
    final generatedId =
        'USR-${normalizedEmail.hashCode.abs().toString().padLeft(6, '0').substring(0, 6)}';

    return VaultUser(
      id: generatedId,
      email: normalizedEmail,
      role: role,
      joinDate: DateTime(2024, 2, 18),
    );
  }
}
