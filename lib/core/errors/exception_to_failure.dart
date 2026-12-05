import 'package:dio/dio.dart';

import 'failures.dart';

Failure mapExceptionToFailure(Object exception) {
  if (exception is DioException) {
    switch (exception.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkFailure();


      case DioExceptionType.badResponse:
        switch (exception.response?.statusCode) {
          case 404:
            return const NotFoundFailure();

          case 409:
            return const AccountAlreadyExistsFailure();

          default:
            return const ServerFailure();
        }
      case DioExceptionType.cancel:
        return const UnexpectedFailure();

      case DioExceptionType.badCertificate:
        return const NetworkFailure();

      case DioExceptionType.unknown:
        return const UnexpectedFailure();
    }
  }

  return const UnexpectedFailure();
}