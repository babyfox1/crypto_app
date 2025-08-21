import 'package:dio/dio.dart';

import '../datasources/crypto_remote_datasource.dart';
import '../models/crypto_model.dart';

class CryptoRepository {
  final CryptoRemoteDataSource remoteDataSource;

  CryptoRepository(Dio dio) : remoteDataSource = CryptoRemoteDataSource(dio);

  Future<List<CryptoModel>> getCryptos({int offset = 0, int limit = 15}) async {
    return await remoteDataSource.getCryptos(offset: offset, limit: limit);
  }
}