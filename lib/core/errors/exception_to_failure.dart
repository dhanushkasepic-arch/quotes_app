import 'package:dio/dio.dart';

import 'failures.dart';

Failure mapExceptionToFailure(Object exception) {
  if (exception is DioException) {
    switch (exception.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure();

      case DioExceptionType.badResponse:
        if (exception.response?.statusCode == 404) {
          return const NotFoundFailure();
        }

        return const ServerFailure();

      default:
        return const UnexpectedFailure();
    }
  }

  return const UnexpectedFailure();
}