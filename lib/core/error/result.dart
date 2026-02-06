import 'package:stock_invstments/core/error/failure.dart';

sealed class Result<Value> {}

class SuccessResult<Value> extends Result<Value> {
  final Value value;

  SuccessResult(this.value);
}

class ErrorResult<Value> extends Result<Value> {
  final Failure failure;

  ErrorResult(this.failure);
}
