import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/api_config.dart';

class HealthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  Future<String> check() async {
    String message;
    try {
      await _dio.get('/');
      message = '✅ Đã kết nối tới backend thành công';
    } on DioException catch (e) {
      message = '❌ Không kết nối được backend: ${e.message}';
    }
    debugPrint(message);
    return message;
  }
}
