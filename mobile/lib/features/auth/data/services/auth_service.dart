import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../models/auth_session.dart';
import '../models/register_request.dart';

class auth_service {
  final Dio dio = create_api_client();

  Future<auth_session> login(String email, String password) async {
    final response = await dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    return auth_session.from_json(response.data as Map<String, dynamic>);
  }

  Future<void> register(register_request request) async {
    await dio.post('/auth/register', data: request.to_json());
  }

  Future<void> resend_otp(String email) async {
    await dio.post('/auth/otp/resend', data: {'email': email});
  }

  // Return the token used to set the password
  Future<String> verify_otp(String email, String code) async {
    final response = await dio.post(
      '/auth/register/verify-otp',
      data: {'email': email, 'code': code},
    );
    return response.data['registration_token'] as String;
  }

  Future<auth_session> set_password(
    String registration_token,
    String password,
    String confirm_password,
  ) async {
    final response = await dio.post(
      '/auth/register/set-password',
      data: {
        'registration_token': registration_token,
        'password': password,
        'confirm_password': confirm_password,
      },
    );
    return auth_session.from_json(response.data as Map<String, dynamic>);
  }

  Future<void> forgot_password(String email) async {
    await dio.post('/auth/password/forgot', data: {'email': email});
  }

  Future<void> reset_password(
    String email,
    String code,
    String password,
    String confirm_password,
  ) async {
    await dio.post(
      '/auth/password/reset',
      data: {
        'email': email,
        'code': code,
        'password': password,
        'confirm_password': confirm_password,
      },
    );
  }

  Future<auth_session> google_login(String id_token) async {
    final response = await dio.post(
      '/auth/google',
      data: {'id_token': id_token},
    );
    return auth_session.from_json(response.data as Map<String, dynamic>);
  }

  Future<auth_session> refresh(String refresh_token) async {
    final response = await dio.post(
      '/auth/refresh',
      data: {'refresh_token': refresh_token},
    );
    return auth_session.from_json(response.data as Map<String, dynamic>);
  }

  Future<void> logout(String refresh_token) async {
    await dio.post('/auth/logout', data: {'refresh_token': refresh_token});
  }
}
