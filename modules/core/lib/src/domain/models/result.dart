

sealed class Result<Value> {}

class SuccessResult<Value> extends Result<Value> {
  final Value value;

  SuccessResult(this.value);
}

class ErrorResult<Value> extends Result<Value> {
  final Exception exception;

  ErrorResult(this.exception);
}

