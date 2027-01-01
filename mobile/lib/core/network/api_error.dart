import 'package:dio/dio.dart';

// Turn a server error into a message for the user
String get_error_message(DioException error) {
  switch (error.response?.statusCode) {
    case 400:
      return 'Dữ liệu chưa hợp lệ';
    case 401:
      return 'Email hoặc mật khẩu không đúng';
    case 403:
      return 'Tài khoản đã bị khóa';
    case 409:
      return 'Email đã được sử dụng';
    case 429:
      return 'Vui lòng chờ 60 giây rồi thử lại';
    case 503:
      return 'Không gửi được email, vui lòng thử lại';
    case null:
      return 'Không kết nối được máy chủ';
    default:
      return 'Có lỗi xảy ra, vui lòng thử lại';
  }
}
