import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news1/core/services/secure_storage/secure_storage_service.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';
import '../api/auth_remote_data_source.dart';

abstract final class _ApiPath {
  static const String auth = '/auth';
}

abstract final class _Keys {
  static const String accessToken = 'access_Token';
  static const String refreshToken = 'refresh_Token';
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({
    required this.secureStorageService,
    required this.talker,
  });

  final SecureStorageService secureStorageService;
  final Talker talker;

  @override
  Future<bool> auth(String login, String password) async {
    final dio = Dio(BaseOptions(baseUrl: 'https://geeks.free.beeceptor.com'));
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

    final response = await dio.post(
      _ApiPath.auth,
      data: {'login': login, 'password': password},
    );

    final data = response.data;
    if (response.statusCode == 200 && data is Map<String, dynamic>) {
      final accessToken = data['accessToken'];
      final refreshToken = data['refreshToken'];

      if (accessToken is String && refreshToken is String) {
        await secureStorageService.write(_Keys.accessToken, accessToken);
        await secureStorageService.write(_Keys.refreshToken, refreshToken);
        return true;
      }
    }

    return false;
  }
}
