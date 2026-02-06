import 'package:stock_invstments/core/error/failure.dart';

class ErrorMapper {
  static Failure mapError(
    Object error, {
    StackTrace? stackTrace,
    String? errorMessage,
  }) {
    return NetworkFailure(message: errorMessage ?? 'Network error');
  }
}
