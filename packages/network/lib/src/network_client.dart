import 'package:dio/dio.dart';
import 'package:network/src/endpoint.dart';

/// Endpoint'i alıp HTTP isteğini atan merkezi istemci.
/// Swift'teki APIClient / Session karşılığı.
class NetworkClient {
  const NetworkClient(this._dio);

  final Dio _dio;

  /// Endpoint'i çalıştırır ve yanıtı [fromJson] ile T'ye dönüştürür.
  Future<T> request<T>(
    Endpoint endpoint, {
    required T Function(dynamic data) fromJson,
  }) async {
    final response = await _dio.request<dynamic>(
      endpoint.fullUrl,
      data: endpoint.body,
      queryParameters: endpoint.queryParameters,
      options: Options(
        method: endpoint.method.value,
        headers: endpoint.headers,
      ),
    );
    return fromJson(response.data);
  }

  /// Ham [Response] döndürür; parse işlemini kendiniz yapmak istediğinizde.
  Future<Response<dynamic>> requestRaw(Endpoint endpoint) {
    return _dio.request<dynamic>(
      endpoint.fullUrl,
      data: endpoint.body,
      queryParameters: endpoint.queryParameters,
      options: Options(
        method: endpoint.method.value,
        headers: endpoint.headers,
      ),
    );
  }
}
