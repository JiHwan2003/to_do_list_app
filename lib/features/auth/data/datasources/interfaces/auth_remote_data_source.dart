abstract class AuthRemoteDataSource {
  Future<String?> login({required String email, required String password});

  Future<String?> register({required String email, required String password});

  Future<void> resetPassword({required String email});

  Future<String?> isLoggedIn();

  Future<void> logOut();
}
