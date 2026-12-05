import 'package:quotes_app/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository authRepository;

  RegisterUseCase({required this.authRepository});

  Future<void> call({
    required String email,
    required String password,
  }) async {
    await authRepository.register(
      email: email,
      password: password,
    );
  }
}