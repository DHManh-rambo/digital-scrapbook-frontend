import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/config/google_config.dart';

class google_sign_in_service {
  static bool is_ready = false;

  // initialize must run only once
  Future<void> prepare() async {
    if (is_ready) {
      return;
    }
    await GoogleSignIn.instance.initialize(
      serverClientId: google_config.server_client_id,
    );
    is_ready = true;
  }

  Future<String?> get_id_token() async {
    await prepare();
    final account = await GoogleSignIn.instance.authenticate();
    return account.authentication.idToken;
  }

  Future<void> sign_out() async {
    await prepare();
    await GoogleSignIn.instance.signOut();
  }
}
