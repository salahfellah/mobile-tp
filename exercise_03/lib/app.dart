import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/crypto_bloc.dart';
import 'repository/crypto_repository.dart';
import 'theme/app_theme.dart';
import 'ui/crypto_tracker_screen.dart';

class CryptoTrackerApp extends StatelessWidget {
  const CryptoTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => CryptoRepository(),
      child: Builder(
        builder: (BuildContext context) {
          return BlocProvider(
            create: (_) => CryptoBloc(context.read<CryptoRepository>()),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Crypto Tracker',
              theme: AppTheme.buildTheme(),
              home: const CryptoTrackerScreen(),
            ),
          );
        },
      ),
    );
  }
}
