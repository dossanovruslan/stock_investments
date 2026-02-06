import 'package:injectable/injectable.dart';
import 'package:stock_invstments/core/error/error_mapper.dart';
import 'package:stock_invstments/core/error/result.dart';
import 'package:stock_invstments/features/main_screen/data/datasources/investments_data_source.dart';
import 'package:stock_invstments/features/main_screen/data/models/stock_request_dto.dart';
import 'package:stock_invstments/features/main_screen/domain/entities/stock.dart';
import 'package:stock_invstments/features/main_screen/domain/repositories/investments_repo.dart';

@LazySingleton(as: InvestmentsRepo)
class InvestmentsRepoImpl implements InvestmentsRepo {
  final InvestmentsDataSource _dataSource;
  InvestmentsRepoImpl(this._dataSource);

  @override
  Future<Result<List<Stock>>> getInvestments({
    bool? compliance,
    String? search,
    String? country,
    int? page,
    int? perPage,
  }) async {
    try {
      final res = await _dataSource.getInvestments(
        StockRequestDto(
          compliance: compliance,
          search: search,
          country: country,
          page: page,
          perPage: perPage,
        ),
      );
      return SuccessResult(res.map((e) => e.toEntity()).toList());
    } catch (e) {
      return ErrorResult(ErrorMapper.mapError(e));
    }
  }
}
