import '../entities/login_response.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase({required this.authRepository});

  Future<LoginResponse> call({
    required String email,
    required String password,
  }) async {
    return authRepository.login(email: email, password: password);
  }
}
