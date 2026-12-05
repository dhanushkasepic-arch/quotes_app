import '../../domain/entities/login_response.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../core/errors/exception_to_failure.dart';
import '../../core/storage/token_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  // Handles secure storage and retrieval of authentication tokens.
  // Its instance is provided through dependency injection.
  final TokenStorage tokenStorage;

  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<void> register({
    required String email,
    required String password,
  }) async {
    try {
      await authRemoteDataSource.register(email: email, password: password);
    } catch (e) {
      throw mapExceptionToFailure(e);
    }
  }

  @override
  Future<void> checkSession() async {
    try {
      await authRemoteDataSource.checkSession();
    } catch (e) {
      throw mapExceptionToFailure(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await authRemoteDataSource.logout();
    } catch (e) {
      throw mapExceptionToFailure(e);
    } finally {
      await tokenStorage.deleteToken();
    }
  }

  @override
  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final loginResponseModel = await authRemoteDataSource.login(
        email: email,
        password: password,
      );
      await tokenStorage.saveToken(loginResponseModel.token);
      final savedToken = await tokenStorage.getToken();
      print('This is the Saved token!!! : $savedToken');
      return LoginResponse(
        message: loginResponseModel.message,
        token: loginResponseModel.token,
        expiresAt: loginResponseModel.expiresAt,
      );
    } catch (e) {
      throw mapExceptionToFailure(e);
    }
  }
}
