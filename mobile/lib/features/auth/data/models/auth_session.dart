class auth_session {
  auth_session({required this.access_token, required this.refresh_token});

  final String access_token;
  final String refresh_token;

  factory auth_session.from_json(Map<String, dynamic> json) {
    return auth_session(
      access_token: json['access_token'] as String,
      refresh_token: json['refresh_token'] as String,
    );
  }
}
