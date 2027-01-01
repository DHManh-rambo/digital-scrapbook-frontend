import 'dart:convert';

bool has_min_length(String password) => password.length >= 8;
bool has_uppercase(String password) => RegExp(r'[A-Z]').hasMatch(password);
bool has_lowercase(String password) => RegExp(r'[a-z]').hasMatch(password);
bool has_number(String password) => RegExp(r'\d').hasMatch(password);

// Same rules as the backend
String? validate_password(String? value) {
  final password = value ?? '';

  final is_valid =
      has_min_length(password) &&
      has_uppercase(password) &&
      has_lowercase(password) &&
      has_number(password);

  if (!is_valid) {
    return 'Mật khẩu chưa đạt yêu cầu';
  }

  // The backend accepts at most 72 bytes
  if (utf8.encode(password).length > 72) {
    return 'Mật khẩu quá dài';
  }
  return null;
}
