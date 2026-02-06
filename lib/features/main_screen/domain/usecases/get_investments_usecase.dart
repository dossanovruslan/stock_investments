import 'package:injectable/injectable.dart';
import 'package:stock_invstments/core/error/result.dart';
import 'package:stock_invstments/features/main_screen/domain/entities/stock.dart';
import 'package:stock_invstments/features/main_screen/domain/repositories/investments_repo.dart';
import 'package:stock_invstments/features/main_screen/domain/usecases/use_case.dart';

@injectable
class GetInvestmentsUsecase
    extends UseCase<Result<List<Stock>>, GetInvestmentsParams> {
  final InvestmentsRepo repo;
  GetInvestmentsUsecase(this.repo);

  @override
  Future<Result<List<Stock>>> call(GetInvestmentsParams params) async {
    final result = await repo.getInvestments(
      compliance: params.compliance,
      search: params.search,
      country: params.country,
      page: params.page,
      perPage: params.perPage,
    );
    return result;
  }
}

class GetInvestmentsParams {
  final bool? compliance;
  final String? search;
  final String? country;
  final int? page;
  final int? perPage;

  GetInvestmentsParams({
    this.compliance,
    this.search,
    this.country,
    this.page,
    this.perPage,
  });
}
