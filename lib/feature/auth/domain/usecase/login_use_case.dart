import 'package:injectable/injectable.dart';
import 'package:news1/feature/auth/domain/repo/auth_repo.dart';

@LazySingleton()
class LoginUseCase {
  const LoginUseCase({required this.repo});

  final AuthRepo repo;

  Future<bool> call(String login, String password) async {
    return repo.auth(login, password);
  }
}
