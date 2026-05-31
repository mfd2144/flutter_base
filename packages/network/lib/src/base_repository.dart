import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:network/src/endpoint.dart';
import 'package:network/src/exceptions/network_exception.dart';
import 'package:network/src/network_client.dart';

abstract class BaseRepository {
  const BaseRepository(this.networkClient);

  final NetworkClient networkClient;

  /// Herhangi bir async işlemi Result'a sarar.
  Future<Result<T>> safeCall<T>(Future<T> Function() call) async {
    try {
      return Success(await call());
    } on DioException catch (e) {
      final error = e.error;
      if (error is NetworkException) return Failure(error);
      return Failure(UnknownException(e.message ?? 'Network error'));
    } on FormatException catch (e) {
      return Failure(ParseException(e.message));
    } catch (e) {
      return Failure(UnknownException(e.toString()));
    }
  }

  /// Endpoint'i çalıştırır ve sonucu Result<T> olarak döndürür.
  /// Repository'lerde kullanılacak ana metot.
  Future<Result<T>> execute<T>(
    Endpoint endpoint, {
    required T Function(dynamic data) fromJson,
  }) =>
      safeCall(() => networkClient.request(endpoint, fromJson: fromJson));
}
