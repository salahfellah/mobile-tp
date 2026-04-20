import 'package:flutter/material.dart';

import '../models/crypto_asset.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.assets});

  final List<CryptoAsset> assets;

  @override
  Widget build(BuildContext context) {
    final totalValue = assets.fold<double>(
      0,
      (double sum, CryptoAsset asset) => sum + asset.price,
    );
    final averageChange =
        assets.fold<double>(
          0,
          (double sum, CryptoAsset asset) => sum + asset.dailyChange,
        ) /
        assets.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Portfolio Snapshot',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Text(
              '\$${totalValue.toStringAsFixed(2)}',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Average move ${averageChange >= 0 ? '+' : ''}${averageChange.toStringAsFixed(2)}%',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
