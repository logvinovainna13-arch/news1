import 'package:injectable/injectable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';


@lazySingleton
class SecureStorageService {
  SecureStorageService(this.flutterSecureStorage);

  final FlutterSecureStorage flutterSecureStorage;

  Future<void> write(String key, String data) {
    return flutterSecureStorage.write(key: key, value: data);
  }

  Future<String?> read(String key) {
    return flutterSecureStorage.read(key: key);
  }

  Future<void> delete(String key) {
    return flutterSecureStorage.delete(key: key);
  }

  Future<void> deleteAll() {
    return flutterSecureStorage.deleteAll();
  }
}
