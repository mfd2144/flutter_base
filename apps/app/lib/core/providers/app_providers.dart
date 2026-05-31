import 'package:app/core/config/app_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network/network.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storage/storage.dart';

part 'app_providers.g.dart';

@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) => DioClient(
      config: ApiConfig(baseUrl: AppConfig.instance.baseUrl),
      enableLogging: kDebugMode,
    );

@Riverpod(keepAlive: true)
NetworkClient networkClient(Ref ref) =>
    NetworkClient(ref.watch(dioClientProvider).client);

@Riverpod(keepAlive: true)
SecureStorage secureStorage(Ref ref) => SecureStorage();

@Riverpod(keepAlive: true)
Future<PreferencesStorage> preferencesStorage(Ref ref) =>
    PreferencesStorage.create();
