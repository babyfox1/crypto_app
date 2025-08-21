class CryptoModel {
  final String id;
  final String symbol;
  final String name;
  final double priceUsd;
  final double changePercent24Hr;

  CryptoModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.priceUsd,
    required this.changePercent24Hr,
  });

  factory CryptoModel.fromJson(Map<String, dynamic> json) {
    return CryptoModel(
      id: json['id']?.toString() ?? 'unknown',
      symbol: json['symbol']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown',
      priceUsd: double.tryParse(json['priceUsd']?.toString() ?? '0') ?? 0,
      changePercent24Hr: double.tryParse(json['changePercent24Hr']?.toString() ?? '0') ?? 0,
    );
  }
}