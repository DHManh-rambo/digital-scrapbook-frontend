class register_request {
  register_request({
    required this.name,
    required this.email,
    this.phone,
    this.date_of_birth,
    this.gender,
  });

  final String name;
  final String email;
  final String? phone;
  final String? date_of_birth;
  final String? gender;

  // Empty optional fields are not sent to the server
  Map<String, dynamic> to_json() {
    return {
      'name': name,
      'email': email,
      if (phone != null) 'phone': phone,
      if (date_of_birth != null) 'date_of_birth': date_of_birth,
      if (gender != null) 'gender': gender,
    };
  }
}
