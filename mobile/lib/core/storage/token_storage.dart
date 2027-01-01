import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class token_storage {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<void> save(String access_token, String refresh_token) async {
    await storage.write(key: 'access_token', value: access_token);
    await storage.write(key: 'refresh_token', value: refresh_token);
  }

  Future<bool> has_session() async {
    return await storage.read(key: 'refresh_token') != null;
  }

  Future<String?> get_refresh_token() {
    return storage.read(key: 'refresh_token');
  }

  Future<void> clear() async {
    await storage.deleteAll();
  }
}
