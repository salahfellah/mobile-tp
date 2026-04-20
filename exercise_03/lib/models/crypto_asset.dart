import 'package:equatable/equatable.dart';

class CryptoAsset extends Equatable {
  const CryptoAsset({
    required this.symbol,
    required this.name,
    required this.price,
    required this.dailyChange,
  });

  final String symbol;
  final String name;
  final double price;
  final double dailyChange;

  CryptoAsset copyWith({
    String? symbol,
    String? name,
    double? price,
    double? dailyChange,
  }) {
    return CryptoAsset(
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      price: price ?? this.price,
      dailyChange: dailyChange ?? this.dailyChange,
    );
  }

  @override
  List<Object> get props => [symbol, name, price, dailyChange];
}
