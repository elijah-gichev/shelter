sealed class Result<T> {
  Result(this.success);

  final bool success;
}

final class SuccessResult<T> extends Result<T> {
  SuccessResult(this.value) : super(true);

  // ignore: void_checks
  static EmptyResult empty() => SuccessResult(() {});

  final T value;
}

final class FailedResult<T> extends Result<T> {
  FailedResult(
    this.exception, {
    this.stackTrace,
  }) : super(false);

  final Object exception;

  final StackTrace? stackTrace;
}

typedef EmptyResult = Result<void>;
