import 'auth_base_view_model.dart';

class reset_password_view_model extends auth_base_view_model {
  Future<bool> reset_password(
    String email,
    String code,
    String password,
    String confirm_password,
  ) async {
    final is_success = await run_request(
      () => service.reset_password(email, code, password, confirm_password),
    );

    if (!is_success && error_message == 'Dữ liệu chưa hợp lệ') {
      error_message = 'Mã sai, đã hết hạn hoặc đã thử quá nhiều lần';
    }
    return is_success;
  }

  Future<bool> resend(String email) {
    return run_request(() => service.forgot_password(email));
  }
}
