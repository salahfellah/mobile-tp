import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth_bloc.dart';
import 'repository/auth_repository.dart';
import 'theme/app_theme.dart';
import 'ui/login/login_screen.dart';

class SecureVaultApp extends StatelessWidget {
  const SecureVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => AuthRepository(),
      child: Builder(
        builder: (BuildContext context) {
          return BlocProvider(
            create: (_) => AuthBloc(context.read<AuthRepository>()),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Secure Vault',
              theme: AppTheme.buildTheme(),
              home: const LoginScreen(),
            ),
          );
        },
      ),
    );
  }
}
