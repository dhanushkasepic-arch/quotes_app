import 'package:dio/dio.dart';
import '../../app/config/environment_config.dart';

class DioClient {
  final String baseUrl;

  DioClient({required this.baseUrl});

  Dio get dio {
    final client = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );

    if (EnvironmentConfig.isDev) {
      client.interceptors.add(
        //interceptors.add() registers an interceptor with Dio.
        //LogInterceptor is provided by Dio.
        LogInterceptor(
          requestBody: true, //requestBody: true logs the request body.
          responseBody: true, //responseBody: true logs the response body
        ),
      );
    }

    return client;
  }
}
