import 'package:dio/dio.dart';
import '../models/login_response_model.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<void> register({
    required String email,
    required String password,
  }) async {
    await dio.post('/register', data: {'email': email, 'password': password});
  }

  Future<void> checkSession() async {
    await dio.get('/session');
  }

  Future<void> logout() async {
    await dio.post('/logout');
  }


  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {


    final response = await dio.post('/login', data: {'email': email, 'password': password});
    return LoginResponseModel.fromJson(
      Map<String, dynamic>.from(response.data),
    );
  }
}
