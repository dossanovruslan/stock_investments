part of 'investments_screen_bloc.dart';

sealed class InvestmentsScreenEvent {}

class FetchInvestments extends InvestmentsScreenEvent {
  final bool? compliance;
  final String? search;
  final String? country;
  final int? page;
  final int? perPage;

  FetchInvestments({
    required this.compliance,
    required this.search,
    required this.country,
    required this.page,
    required this.perPage,
  });
}
