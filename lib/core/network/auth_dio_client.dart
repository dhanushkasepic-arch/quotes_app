
import 'package:dio/dio.dart';
import '../../app/config/environment_config.dart';
import '../storage/token_storage.dart';

class AuthDioClient {
  final String baseUrl;
  final Dio dio;
  final TokenStorage tokenStorage;

  AuthDioClient({
    required this.baseUrl,
    required this.tokenStorage,
  }) : dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
    ),
  ) {
    if (EnvironmentConfig.isDev) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
        ),
      );
    }

    // Authentication interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await tokenStorage.getToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },
      ),
    );
  }
}
