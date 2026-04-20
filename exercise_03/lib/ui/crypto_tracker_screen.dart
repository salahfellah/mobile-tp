import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/crypto_bloc.dart';
import '../bloc/crypto_event.dart';
import '../bloc/crypto_state.dart';
import '../models/crypto_asset.dart';
import '../widgets/crypto_price_card.dart';
import '../widgets/shimmer_price_list.dart';
import '../widgets/summary_card.dart';

class CryptoTrackerScreen extends StatelessWidget {
  const CryptoTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crypto Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.read<CryptoBloc>().add(const FetchPrices()),
        icon: const Icon(Icons.sync_rounded),
        label: const Text('Fetch prices'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: BlocBuilder<CryptoBloc, CryptoState>(
            builder: (BuildContext context, CryptoState state) {
              return switch (state) {
                CryptoInitial() => const _InitialStateView(),
                CryptoLoading() => const ShimmerPriceList(),
                CryptoLoaded() => _LoadedStateView(assets: state.assets),
                CryptoError() => _ErrorStateView(message: state.message),
              };
            },
          ),
        ),
      ),
    );
  }
}

class _InitialStateView extends StatelessWidget {
  const _InitialStateView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.candlestick_chart_rounded,
                size: 56,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Fetch latest prices',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tap the floating action button to simulate a market refresh.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadedStateView extends StatelessWidget {
  const _LoadedStateView({required this.assets});

  final List<CryptoAsset> assets;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SummaryCard(assets: assets),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: () {
              context.read<CryptoBloc>().add(const RandomizePortfolio());
            },
            icon: const Icon(Icons.shuffle_rounded),
            label: const Text('Randomize Portfolio'),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            itemCount: assets.length,
            itemBuilder: (BuildContext context, int index) {
              return CryptoPriceCard(asset: assets[index]);
            },
            separatorBuilder: (_, _) => const SizedBox(height: 12),
          ),
        ),
      ],
    );
  }
}

class _ErrorStateView extends StatelessWidget {
  const _ErrorStateView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 52),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () =>
                    context.read<CryptoBloc>().add(const FetchPrices()),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
