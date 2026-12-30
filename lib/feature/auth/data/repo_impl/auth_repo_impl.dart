import 'package:injectable/injectable.dart';
import '../../domain/repo/auth_repo.dart';
import '../data_source/remote/api/auth_remote_data_source.dart';

@LazySingleton(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl({required this.dataSource});

  final AuthRemoteDataSource dataSource;

  @override
  Future<bool> auth(String login, String password)async {
    return dataSource.auth(login, password);
  }
}
