sealed class NetworkException implements Exception {
  const NetworkException(this.message);
  final String message;
}

final class UnauthorizedException extends NetworkException {
  const UnauthorizedException() : super('Unauthorized. Please login again.');
}

final class NotFoundException extends NetworkException {
  const NotFoundException(super.message);
}

final class ServerException extends NetworkException {
  const ServerException(super.message);
  factory ServerException.fromStatusCode(int statusCode) =>
      ServerException('Server error: $statusCode');
}

final class NetworkConnectionException extends NetworkException {
  const NetworkConnectionException()
      : super('No internet connection. Please check your network.');
}

final class TimeoutException extends NetworkException {
  const TimeoutException() : super('Request timed out. Please try again.');
}

final class ParseException extends NetworkException {
  const ParseException(super.message);
}

final class UnknownException extends NetworkException {
  const UnknownException([super.message = 'An unexpected error occurred.']);
}
