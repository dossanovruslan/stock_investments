part of 'investments_screen_bloc.dart';

sealed class InvestmentsScreenState {}

final class InvestmentsScreenInitial extends InvestmentsScreenState {}

final class InvestmentsScreenLoading extends InvestmentsScreenState {}

final class InvestmentsScreenLoaded extends InvestmentsScreenState {
  final List<Stock> stocks;

  InvestmentsScreenLoaded(this.stocks);
}

final class InvestmentsScreenError extends InvestmentsScreenState {
  final String message;

  InvestmentsScreenError(this.message);
}
