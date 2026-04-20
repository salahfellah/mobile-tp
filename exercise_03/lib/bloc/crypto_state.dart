import 'package:equatable/equatable.dart';

import '../models/crypto_asset.dart';

sealed class CryptoState extends Equatable {
  const CryptoState();

  @override
  List<Object?> get props => [];
}

class CryptoInitial extends CryptoState {
  const CryptoInitial();
}

class CryptoLoading extends CryptoState {
  const CryptoLoading();
}

class CryptoLoaded extends CryptoState {
  const CryptoLoaded(this.assets);

  final List<CryptoAsset> assets;

  @override
  List<Object?> get props => [assets];
}

class CryptoError extends CryptoState {
  const CryptoError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
