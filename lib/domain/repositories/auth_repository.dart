import '../entities/login_response.dart';

abstract class AuthRepository {
  Future<void> register({required String email, required String password});

  Future<void> checkSession();

  Future<void> logout();

  Future<LoginResponse> login({
    required String email,
    required String password,
  });
}
