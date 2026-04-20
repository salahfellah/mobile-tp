import 'package:flutter_bloc/flutter_bloc.dart';

import '../repository/crypto_repository.dart';
import 'crypto_event.dart';
import 'crypto_state.dart';

class CryptoBloc extends Bloc<CryptoEvent, CryptoState> {
  CryptoBloc(this._cryptoRepository) : super(const CryptoInitial()) {
    on<FetchPrices>(_onFetchPrices);
    on<RandomizePortfolio>(_onRandomizePortfolio);
  }

  final CryptoRepository _cryptoRepository;

  Future<void> _onFetchPrices(
    FetchPrices event,
    Emitter<CryptoState> emit,
  ) async {
    emit(const CryptoLoading());

    try {
      final assets = await _cryptoRepository.fetchPrices();
      emit(CryptoLoaded(assets));
    } catch (_) {
      emit(const CryptoError('Unable to load prices. Try again.'));
    }
  }

  void _onRandomizePortfolio(
    RandomizePortfolio event,
    Emitter<CryptoState> emit,
  ) {
    final currentState = state;

    if (currentState is! CryptoLoaded) {
      return;
    }

    // Keep the API simulation isolated inside the repository.
    final randomizedAssets = _cryptoRepository.randomizePortfolio(
      currentState.assets,
    );
    emit(CryptoLoaded(randomizedAssets));
  }
}
