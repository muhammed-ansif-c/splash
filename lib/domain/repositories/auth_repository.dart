abstract class AuthRepository {
  Future<dynamic> login(String email, String password);

  Future<dynamic> signup(String email, String password);

  Future<void> logout();

  Future<dynamic> getCurrentUser();
}