import 'package:dio/dio.dart';
import '../models/crypto_model.dart';
import '../../utils/constants.dart';

class CryptoRemoteDataSource {
  final Dio dio;

  CryptoRemoteDataSource(this.dio);

  Future<List<CryptoModel>> getCryptos({int offset = 0, int limit = ApiConstants.itemsPerPage}) async {
    try {
      final response = await dio.get(
        '/assets',
        queryParameters: {
          'apiKey': ApiConstants.apiKey,
          'offset': offset,
          'limit': limit,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        return data.map((json) => CryptoModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cryptos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load cryptos: $e');
    }
  }
}