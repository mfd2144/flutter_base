import 'package:dio/dio.dart';
import 'package:network/src/api_config.dart';
import 'package:network/src/interceptors/auth_interceptor.dart';
import 'package:network/src/interceptors/error_interceptor.dart';
import 'package:network/src/interceptors/logging_interceptor.dart';

class DioClient {
  DioClient({
    required ApiConfig config,
    String? Function()? tokenProvider,
    List<Interceptor>? extraInterceptors,
    bool enableLogging = false,
  }) {
    _dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: Duration(milliseconds: config.connectTimeoutMs),
        receiveTimeout: Duration(milliseconds: config.receiveTimeoutMs),
        sendTimeout: Duration(milliseconds: config.sendTimeoutMs),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      ),
    );

    _dio.interceptors.addAll([
      if (tokenProvider != null) AuthInterceptor(tokenProvider: tokenProvider),
      ErrorInterceptor(),
      if (enableLogging) LoggingInterceptor(),
      ...?extraInterceptors,
    ]);
  }

  late final Dio _dio;
  Dio get client => _dio;
}
