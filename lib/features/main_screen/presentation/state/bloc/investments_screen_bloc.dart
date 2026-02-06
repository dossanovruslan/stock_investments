import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:stock_invstments/core/error/result.dart';
import 'package:stock_invstments/features/main_screen/domain/entities/stock.dart';
import 'package:stock_invstments/features/main_screen/domain/usecases/get_investments_usecase.dart';
part 'investments_screen_event.dart';
part 'investments_screen_state.dart';

@injectable
class InvestmentsScreenBloc
    extends Bloc<InvestmentsScreenEvent, InvestmentsScreenState> {
  final GetInvestmentsUsecase getInvestmentsUsecase;

  InvestmentsScreenBloc(this.getInvestmentsUsecase)
    : super(InvestmentsScreenInitial()) {
    on<FetchInvestments>((event, emit) async {
      emit(InvestmentsScreenLoading());
      final result = await getInvestmentsUsecase(
        GetInvestmentsParams(
          compliance: event.compliance,
          search: event.search,
          country: event.country,
          page: event.page,
          perPage: event.perPage,
        ),
      );
      switch (result) {
        case SuccessResult<List<Stock>>():
          emit(InvestmentsScreenLoaded(result.value));
        case ErrorResult():
          emit(InvestmentsScreenError(result.failure.toString()));
      }
    });
  }
}
