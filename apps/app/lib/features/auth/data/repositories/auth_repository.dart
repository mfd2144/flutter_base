import 'package:app/core/providers/app_providers.dart';
import 'package:app/features/auth/data/models/user_model.dart';
import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network/network.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

abstract interface class AuthRepository {
  Future<Result<UserModel>> login({
    required String email,
    required String password,
  });
  Future<Result<void>> logout();
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    AuthRepositoryImpl(ref.watch(networkClientProvider));

class AuthRepositoryImpl extends BaseRepository implements AuthRepository {
  const AuthRepositoryImpl(super.networkClient);

  @override
  Future<Result<UserModel>> login({
    required String email,
    required String password,
  }) async =>
      Success(UserModel(id: '1', email: email, name: 'Test User'));

  @override
  Future<Result<void>> logout() async => const Success(null);
}
