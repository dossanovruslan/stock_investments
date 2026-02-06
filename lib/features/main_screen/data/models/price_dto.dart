import 'package:stock_invstments/features/main_screen/domain/entities/price.dart';

class PriceDto {
  final double price;
  final double changePercent;

  PriceDto({required this.price, required this.changePercent});

  factory PriceDto.fromJson(Map<String, dynamic> json) {
    return PriceDto(
      price: (json['price'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
    );
  }

  Price toEntity() {
    return Price(price: price, changePercent: changePercent);
  }
}
