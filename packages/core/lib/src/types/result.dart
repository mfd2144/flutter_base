sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => switch (this) {
        Success<T>(data: final d) => d,
        Failure<T>() => null,
      };

  Exception? get errorOrNull => switch (this) {
        Success<T>() => null,
        Failure<T>(error: final e) => e,
      };

  R when<R>({
    required R Function(T data) success,
    required R Function(Exception error) failure,
  }) =>
      switch (this) {
        Success<T>(data: final d) => success(d),
        Failure<T>(error: final e) => failure(e),
      };

  Result<R> map<R>(R Function(T data) transform) => switch (this) {
        Success<T>(data: final d) => Success(transform(d)),
        Failure<T>(error: final e) => Failure(e),
      };
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final Exception error;
}
