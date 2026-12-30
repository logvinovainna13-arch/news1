// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:news1/core/di/service_locator.dart' as _i950;
import 'package:news1/core/services/secure_storage/secure_storage_service.dart'
    as _i1025;
import 'package:news1/feature/auth/data/data_source/remote/api/auth_remote_data_source.dart'
    as _i1039;
import 'package:news1/feature/auth/data/data_source/remote/impl/auth_remote_data_source_impl.dart'
    as _i839;
import 'package:news1/feature/auth/data/repo_impl/auth_repo_impl.dart' as _i293;
import 'package:news1/feature/auth/domain/repo/auth_repo.dart' as _i170;
import 'package:news1/feature/auth/domain/usecase/login_use_case.dart' as _i277;
import 'package:news1/feature/auth/ui/bloc/auth_bloc.dart' as _i686;
import 'package:news1/news/data/data_source/remote/api/news_remote_data_source.dart'
    as _i264;
import 'package:news1/news/data/data_source/remote/impl/news_remote_data_source_impl.dart'
    as _i553;
import 'package:news1/news/data/repo_impl/news_repo_impl.dart' as _i901;
import 'package:news1/news/domain/repo/news_repo.dart' as _i933;
import 'package:news1/news/domain/usecase/get_news_articles_use_case.dart'
    as _i1040;
import 'package:news1/news/ui/bloc/news_bloc.dart' as _i1063;
import 'package:talker_flutter/talker_flutter.dart' as _i207;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.singleton<_i207.Talker>(() => appModule.talker);
    gh.singleton<_i558.FlutterSecureStorage>(
      () => appModule.flutterSecureStorage,
    );
    gh.singleton<_i361.Dio>(() => appModule.dio(gh<_i207.Talker>()));
    gh.lazySingleton<_i1025.SecureStorageService>(
      () => _i1025.SecureStorageService(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i264.NewsRemoteDataSource>(
      () => _i553.NewsRemoteDataSourceImpl(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1039.AuthRemoteDataSource>(
      () => _i839.AuthRemoteDataSourceImpl(
        secureStorageService: gh<_i1025.SecureStorageService>(),
        talker: gh<_i207.Talker>(),
      ),
    );
    gh.lazySingleton<_i933.NewsRepo>(
      () => _i901.NewsRepoImpl(dataSource: gh<_i264.NewsRemoteDataSource>()),
    );
    gh.lazySingleton<_i170.AuthRepo>(
      () => _i293.AuthRepoImpl(dataSource: gh<_i1039.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i277.LoginUseCase>(
      () => _i277.LoginUseCase(repo: gh<_i170.AuthRepo>()),
    );
    gh.lazySingleton<_i1040.GetNewsArticlesUseCase>(
      () => _i1040.GetNewsArticlesUseCase(repo: gh<_i933.NewsRepo>()),
    );
    gh.factory<_i1063.NewsBloc>(
      () => _i1063.NewsBloc(
        getNewsArticlesUseCase: gh<_i1040.GetNewsArticlesUseCase>(),
      ),
    );
    gh.factory<_i686.AuthBloc>(
      () => _i686.AuthBloc(loginUseCase: gh<_i277.LoginUseCase>()),
    );
    return this;
  }
}

class _$AppModule extends _i950.AppModule {}
