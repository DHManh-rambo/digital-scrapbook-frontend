import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/network/api_error.dart';
import '../../../core/storage/token_storage.dart';
import '../data/services/auth_service.dart';
import '../data/services/google_sign_in_service.dart';

class login_view_model extends ChangeNotifier {
  final auth_service service = auth_service();
  final token_storage storage = token_storage();

  bool is_loading = false;
  String? error_message;

  // Return true when login succeeds
  Future<bool> login(String email, String password) async {
    is_loading = true;
    error_message = null;
    notifyListeners();

    bool is_success = false;
    try {
      final session = await service.login(email.trim(), password);
      await storage.save(session.access_token, session.refresh_token);
      is_success = true;
    } on DioException catch (error) {
      error_message = get_error_message(error);
    }

    is_loading = false;
    notifyListeners();
    return is_success;
  }

  Future<bool> login_with_google() async {
    is_loading = true;
    error_message = null;
    notifyListeners();

    bool is_success = false;
    try {
      final id_token = await google_sign_in_service().get_id_token();

      if (id_token == null) {
        error_message = 'Không lấy được thông tin từ Google';
      } else {
        final session = await service.google_login(id_token);
        await storage.save(session.access_token, session.refresh_token);
        is_success = true;
      }
    } on GoogleSignInException catch (error) {
      // No message when the user closes the Google window
      if (error.code != GoogleSignInExceptionCode.canceled) {
        error_message = 'Đăng nhập Google thất bại';
      }
    } on DioException catch (error) {
      final status_code = error.response?.statusCode;

      if (status_code == 401) {
        error_message = 'Đăng nhập Google thất bại';
      } else if (status_code == 409) {
        error_message = 'Vui lòng đăng nhập bằng mật khẩu';
      } else {
        error_message = get_error_message(error);
      }
    }

    is_loading = false;
    notifyListeners();
    return is_success;
  }
}
