import 'dart:async';
import 'dart:math';

import '../models/crypto_asset.dart';

class CryptoRepository {
  final Random _random = Random();

  Future<List<CryptoAsset>> fetchPrices() async {
    await Future<void>.delayed(const Duration(seconds: 2));

    return <CryptoAsset>[
      _buildAsset('BTC', 'Bitcoin', 65120),
      _buildAsset('ETH', 'Ethereum', 3190),
      _buildAsset('SOL', 'Solana', 142),
      _buildAsset('BNB', 'Binance Coin', 598),
      _buildAsset('ADA', 'Cardano', 0.72),
    ];
  }

  List<CryptoAsset> randomizePortfolio(List<CryptoAsset> currentAssets) {
    return currentAssets.map((CryptoAsset asset) {
      final percentageDrift = (_random.nextDouble() * 8) - 4;
      final updatedPrice = asset.price * (1 + (percentageDrift / 100));

      return asset.copyWith(
        price: double.parse(updatedPrice.toStringAsFixed(2)),
        dailyChange: double.parse(percentageDrift.toStringAsFixed(2)),
      );
    }).toList();
  }

  CryptoAsset _buildAsset(String symbol, String name, double basePrice) {
    final percentageDrift = (_random.nextDouble() * 10) - 5;
    final adjustedPrice = basePrice * (1 + (percentageDrift / 100));

    return CryptoAsset(
      symbol: symbol,
      name: name,
      price: double.parse(adjustedPrice.toStringAsFixed(2)),
      dailyChange: double.parse(percentageDrift.toStringAsFixed(2)),
    );
  }
}
