import 'package:stock_invstments/core/error/result.dart';
import 'package:stock_invstments/features/main_screen/domain/entities/stock.dart';

abstract interface class InvestmentsRepo {
  Future<Result<List<Stock>>> getInvestments({
    bool? compliance,
    String? search,
    String? country,
    int? page,
    int? perPage,
  });
}
