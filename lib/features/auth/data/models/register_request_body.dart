class RegisterRequestBody {
  final String name;
  final String email;
  final String password;
  final String avatar;

  RegisterRequestBody({
    required this.name,
    required this.email,
    required this.password,
    required this.avatar,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'avatar': avatar,
    };
  }
}
