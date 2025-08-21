part of 'crypto_bloc.dart';

@immutable
abstract class CryptoState {}

class CryptoInitial extends CryptoState {}

class CryptoLoading extends CryptoState {}

class CryptoLoaded extends CryptoState {
  final List<CryptoModel> cryptos;
  final bool hasReachedMax;

  CryptoLoaded({
    required this.cryptos,
    this.hasReachedMax = false,
  });

  CryptoLoaded copyWith({
    List<CryptoModel>? cryptos,
    bool? hasReachedMax,
  }) {
    return CryptoLoaded(
      cryptos: cryptos ?? this.cryptos,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

class CryptoError extends CryptoState {
  final String message;

  CryptoError(this.message);
}