part of 'crypto_bloc.dart';

@immutable
abstract class CryptoEvent {}

class LoadCryptoEvent extends CryptoEvent {}

class LoadMoreCryptoEvent extends CryptoEvent {}