import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../core/network/api_error.dart';
import '../data/services/auth_service.dart';

// Shared loading and error handling
class auth_base_view_model extends ChangeNotifier {
  final auth_service service = auth_service();

  bool is_loading = false;
  bool is_disposed = false;
  String? error_message;

  Future<bool> run_request(Future<void> Function() request) async {
    is_loading = true;
    error_message = null;
    notifyListeners();

    bool is_success = false;
    try {
      await request();
      is_success = true;
    } on DioException catch (error) {
      error_message = get_error_message(error);
    }

    is_loading = false;
    // The user may have left the screen while waiting
    if (!is_disposed) {
      notifyListeners();
    }
    return is_success;
  }

  @override
  void dispose() {
    is_disposed = true;
    super.dispose();
  }
}
