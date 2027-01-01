import '../data/models/register_request.dart';
import 'auth_base_view_model.dart';

class register_view_model extends auth_base_view_model {
  Future<bool> register(register_request request) {
    return run_request(() => service.register(request));
  }
}
