import '../../../core/storage/token_storage.dart';
import 'auth_base_view_model.dart';

class set_password_view_model extends auth_base_view_model {
  final token_storage storage = token_storage();

  Future<bool> set_password(
    String registration_token,
    String password,
    String confirm_password,
  ) async {
    final is_success = await run_request(() async {
      final session = await service.set_password(
        registration_token,
        password,
        confirm_password,
      );
      await storage.save(session.access_token, session.refresh_token);
    });

    // On this screen, error 401 means the registration token expired
    if (!is_success && error_message == 'Email hoặc mật khẩu không đúng') {
      error_message = 'Phiên đăng ký đã hết hạn, vui lòng đăng ký lại';
    }
    return is_success;
  }
}
