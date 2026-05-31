import 'package:network/src/http_method.dart';

/// Swift'teki URLRequestConvertible / TargetType karşılığı.
/// Her API isteği bu sınıfı implement eden bir sınıf/enum olarak tanımlanır.
abstract class Endpoint {
  const Endpoint();

  String get baseUrl;
  String get path;
  HttpMethod get method;

  /// İsteğe özgü header'lar. DioClient'taki varsayılan header'larla merge edilir.
  Map<String, String>? get headers => null;

  /// URL query parametreleri (?key=value&...)
  Map<String, dynamic>? get queryParameters => null;

  /// POST / PUT / PATCH body. Dio otomatik JSON'a serialize eder.
  dynamic get body => null;

  /// Tüm URL: baseUrl + path
  String get fullUrl => '$baseUrl$path';
}
