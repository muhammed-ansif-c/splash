

import 'package:flutter_riverpod/legacy.dart';
import 'package:splash/application/state/auth_state.dart';
import 'package:splash/core/utils/firebase_error_mapper.dart';
import 'package:splash/infrastructure/repositories/auth_repository_impl.dart';
import 'package:splash/infrastructure/services/auth_service.dart';

final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepositoryImpl _repository =
      AuthRepositoryImpl(AuthService());

  AuthNotifier() : super(const AuthState());

  Future<void> login(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final user = await _repository.login(email, password);

      state = state.copyWith(isLoading: false, user: user);
    } catch (e) {
  final message = mapFirebaseError(e);

  state = state.copyWith(
    isLoading: false,
    error: message,
  );
}
  }

  Future<void> signup(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final user = await _repository.signup(email, password);

      state = state.copyWith(isLoading: false, user: user);
    } catch (e) {
  final message = mapFirebaseError(e);

  state = state.copyWith(
    isLoading: false,
    error: message,
  );
}
  }

  Future<void> logout() async {
    await _repository.logout();
    state = const AuthState();
  }

  void checkAuth() async {
    final user = await _repository.getCurrentUser();
    state = state.copyWith(user: user);
  }


  
}