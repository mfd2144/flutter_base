import 'package:dio/dio.dart';
import 'package:network/src/exceptions/network_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout =>
        const TimeoutException(),
      DioExceptionType.connectionError => const NetworkConnectionException(),
      DioExceptionType.badResponse => _fromStatusCode(err.response),
      _ => UnknownException(err.message ?? 'Unknown error'),
    };
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: exception,
        type: err.type,
        response: err.response,
      ),
    );
  }

  NetworkException _fromStatusCode(Response? response) {
    return switch (response?.statusCode) {
      401 => const UnauthorizedException(),
      404 => const NotFoundException('Resource not found.'),
      int code when code >= 500 => ServerException.fromStatusCode(code),
      _ => const UnknownException(),
    };
  }
}
