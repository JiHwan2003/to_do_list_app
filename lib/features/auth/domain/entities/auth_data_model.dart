class AuthDataModel {
  final String? email;
  final String? password;

  AuthDataModel({
    required this.email,
    required this.password,
  });

  AuthDataModel copyWith({
    String? email,
    String? password,
  }) {
    return AuthDataModel(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
