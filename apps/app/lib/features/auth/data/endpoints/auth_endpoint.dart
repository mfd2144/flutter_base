import 'package:app/core/config/app_config.dart';
import 'package:network/network.dart';

sealed class AuthEndpoint extends Endpoint {
  const AuthEndpoint();

  @override
  String get baseUrl => AppConfig.instance.baseUrl;
}

final class LoginEndpoint extends AuthEndpoint {
  const LoginEndpoint({required this.email, required this.password});

  final String email;
  final String password;

  @override
  String get path => '/auth/login';

  @override
  HttpMethod get method => HttpMethod.post;

  @override
  dynamic get body => {'email': email, 'password': password};
}

final class LogoutEndpoint extends AuthEndpoint {
  const LogoutEndpoint();

  @override
  String get path => '/auth/logout';

  @override
  HttpMethod get method => HttpMethod.post;
}
