import 'package:stock_invstments/features/main_screen/data/models/price_dto.dart';
import 'package:stock_invstments/features/main_screen/domain/entities/stock.dart';

class StockDto {
  final int id;
  final String companyName;
  final String tradingSymbol;
  final String logo;
  final String currency;
  final bool shariahCheck;
  final DateTime analysisDate;
  final bool isCompliant;
  final PriceDto price;

  StockDto({
    required this.id,
    required this.companyName,
    required this.tradingSymbol,
    required this.logo,
    required this.currency,
    required this.shariahCheck,
    required this.analysisDate,
    required this.isCompliant,
    required this.price,
  });

  factory StockDto.fromJson(Map<String, dynamic> json) {
    return StockDto(
      id: json['id'],
      companyName: json['companyName'],
      tradingSymbol: json['tradingSymbol'],
      logo: json['logo'],
      currency: json['currency'],
      shariahCheck: json['shariahCheck'],
      analysisDate: DateTime.parse(json['analysisDate']),
      isCompliant: json['isCompliant'],
      price: PriceDto.fromJson(json['price']),
    );
  }

  Stock toEntity() {
    return Stock(
      id: id,
      companyName: companyName,
      tradingSymbol: tradingSymbol,
      logo: logo,
      currency: currency,
      shariahCheck: shariahCheck,
      analysisDate: analysisDate,
      isCompliant: isCompliant,
      price: price.toEntity(),
    );
  }
}
