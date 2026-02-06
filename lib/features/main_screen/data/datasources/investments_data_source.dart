import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:stock_invstments/features/main_screen/data/models/stock_dto.dart';
import 'package:stock_invstments/features/main_screen/data/models/stock_request_dto.dart';

abstract interface class InvestmentsDataSource {
  Future<List<StockDto>> getInvestments(StockRequestDto request);
}

@LazySingleton(as: InvestmentsDataSource)
class InvestmentsDataSourceImpl implements InvestmentsDataSource {
  final _dio = Dio();
  final String _baseUrl = 'https://dev.codeunion.kz/ailat/api/';
  @override
  Future<List<StockDto>> getInvestments(StockRequestDto request) async {
    final res = await _dio.get(
      '${_baseUrl}stocks/list',
      queryParameters: request.toMap(),
    );
    return (res.data["data"] as List).map((e) => StockDto.fromJson(e)).toList();
  }
}
