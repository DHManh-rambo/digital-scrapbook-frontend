import 'auth_base_view_model.dart';

class verify_otp_view_model extends auth_base_view_model {
  String? registration_token;

  Future<bool> verify(String email, String code) async {
    final is_success = await run_request(() async {
      registration_token = await service.verify_otp(email, code);
    });

    if (!is_success && error_message == 'Dữ liệu chưa hợp lệ') {
      error_message = 'Mã sai, đã hết hạn hoặc đã thử quá nhiều lần';
    }
    return is_success;
  }

  Future<bool> resend(String email) {
    return run_request(() => service.resend_otp(email));
  }
}
