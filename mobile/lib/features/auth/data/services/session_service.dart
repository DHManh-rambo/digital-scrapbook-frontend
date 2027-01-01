import 'package:dio/dio.dart';

import '../../../../core/storage/token_storage.dart';
import 'auth_service.dart';
import 'google_sign_in_service.dart';

class session_service {
  final auth_service service = auth_service();
  final token_storage storage = token_storage();

  // Return true when the user is still logged in
  Future<bool> restore_session() async {
    final refresh_token = await storage.get_refresh_token();

    if (refresh_token == null) {
      return false;
    }

    try {
      final session = await service.refresh(refresh_token);
      await storage.save(session.access_token, session.refresh_token);
      return true;
    } on DioException catch (error) {
      final status_code = error.response?.statusCode;

      if (status_code == 401 || status_code == 403) {
        await storage.clear();
        return false;
      }
      // No network or server error: keep the user logged in
      return true;
    }
  }

  Future<void> logout() async {
    final refresh_token = await storage.get_refresh_token();

    if (refresh_token != null) {
      try {
        await service.logout(refresh_token);
      } on DioException {
        // Still log out on this device
      }
    }
    await storage.clear();

    try {
      await google_sign_in_service().sign_out();
    } on Exception {
      // Google sign out must not block logout
    }
  }
}
