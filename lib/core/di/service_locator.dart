import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'service_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
void setupServiceLocator() => getIt.init();

@module
abstract class AppModule {
  @singleton
  Talker get talker => TalkerFlutter.init();

  @singleton
  FlutterSecureStorage get flutterSecureStorage=> FlutterSecureStorage();

  @singleton
  Dio dio(Talker talker) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    dio.interceptors.add(
      TalkerDioLogger(
        talker: talker,
        settings: const TalkerDioLoggerSettings(
          printRequestData: true,
          printRequestHeaders: false,
          printResponseData: true,
          printResponseMessage: true,
          printResponseHeaders: true,
          printResponseTime: true,
        ),
      ),
    );
    return dio;
  }
}
