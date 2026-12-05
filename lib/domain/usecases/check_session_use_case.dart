import '../repositories/auth_repository.dart';

class CheckSessionUseCase {
  final AuthRepository authRepository;

  CheckSessionUseCase({required this.authRepository});

  Future<void> call() async {
    return authRepository.checkSession();
  }
}

