import 'package:bloc/bloc.dart';
import 'package:crypto_list_app/utils/constants.dart';
import 'package:meta/meta.dart';

import '../../data/repositories/crypto_repository.dart';
import '../../data/models/crypto_model.dart';

part 'crypto_event.dart';
part 'crypto_state.dart';

class CryptoBloc extends Bloc<CryptoEvent, CryptoState> {
  final CryptoRepository cryptoRepository;
  int currentPage = 0;
  bool hasReachedMax = false;

  CryptoBloc({required this.cryptoRepository}) : super(CryptoInitial()) {
    on<LoadCryptoEvent>(_onLoadCrypto);
    on<LoadMoreCryptoEvent>(onLoadMoreCrypto);
  }

  Future<void> _onLoadCrypto(
    LoadCryptoEvent event,
    Emitter<CryptoState> emit,
  ) async {
    emit(CryptoLoading());
    try {
      final cryptos = await cryptoRepository.getCryptos(offset: 0);
      emit(CryptoLoaded(
        cryptos: cryptos,
        hasReachedMax: cryptos.length < ApiConstants.itemsPerPage,
      ));
      currentPage = 1;
    } catch (e) {
      emit(CryptoError(e.toString()));
    }
  }

  Future<void> onLoadMoreCrypto(
    LoadMoreCryptoEvent event,
    Emitter<CryptoState> emit,
  ) async {
    if (state is CryptoLoaded) {
      final currentState = state as CryptoLoaded;
      if (currentState.hasReachedMax) return;

      try {
        final newCryptos = await cryptoRepository.getCryptos(
          offset: currentPage * ApiConstants.itemsPerPage,
        );

        if (newCryptos.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(CryptoLoaded(
            cryptos: [...currentState.cryptos, ...newCryptos],
            hasReachedMax: newCryptos.length < ApiConstants.itemsPerPage,
          ));
          currentPage++;
        }
      } catch (e) {
        emit(CryptoError(e.toString()));
      }
    }
  }
}