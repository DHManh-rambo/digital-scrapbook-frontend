import 'auth_base_view_model.dart';

class forgot_password_view_model extends auth_base_view_model {
  Future<bool> send_code(String email) {
    return run_request(() => service.forgot_password(email));
  }
}
