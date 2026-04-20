import 'package:equatable/equatable.dart';

sealed class CryptoEvent extends Equatable {
  const CryptoEvent();

  @override
  List<Object?> get props => [];
}

class FetchPrices extends CryptoEvent {
  const FetchPrices();
}

class RandomizePortfolio extends CryptoEvent {
  const RandomizePortfolio();
}
