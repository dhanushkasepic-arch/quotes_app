
import 'package:dio/dio.dart';
import '../../app/config/environment_config.dart';

class DioClient {
  final String baseUrl;
  final Dio dio;


 // Dio get dio {
 //   final client = Dio(...);
 //   return client;
 // }   -----------Every time you accessed dio, it created another instance.

  DioClient({required this.baseUrl})
      : dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
    ),
  ) {
    if (EnvironmentConfig.isDev) {
      dio.interceptors.add(
        // interceptors.add() registers an interceptor with Dio.
        // LogInterceptor is provided by Dio.
        LogInterceptor(
          requestBody: true, // requestBody: true logs the request body.
          responseBody: true, // responseBody: true logs the response body.
        ),
      );
    }
  }
}
