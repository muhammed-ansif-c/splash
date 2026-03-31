

import 'package:splash/domain/repositories/auth_repository.dart';
import 'package:splash/infrastructure/services/auth_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Future<dynamic> login(String email, String password) {
    return _authService.login(email, password);
  }

  @override
  Future<dynamic> signup(String email, String password) {
    return _authService.signup(email, password);
  }

  @override
  Future<void> logout() {
    return _authService.logout();
  }

  @override
  Future<dynamic> getCurrentUser() async {
    return _authService.getCurrentUser();
  }
}