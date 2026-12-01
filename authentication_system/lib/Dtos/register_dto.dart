class RegisterDto {
  final String username;
  final String fullName;
  final String email;
  final String password;
  RegisterDto({
    required this.username,
    required this.fullName,
    required this.email,
    required this.password,
  });
  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "username": username,
      "email": email,
      "password": password,
    };
  }
}
