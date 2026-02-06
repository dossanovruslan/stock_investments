class StockRequestDto {
  final bool? compliance;
  final String? search;
  final String? country;
  final int? page;
  final int? perPage;

  StockRequestDto({
    this.compliance,
    this.search,
    this.country,
    this.page,
    this.perPage,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compliance': compliance,
      'search': search,
      'country': country,
      'page': page,
      'perPage': perPage,
    };
  }
}
