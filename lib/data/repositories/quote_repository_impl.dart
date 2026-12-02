import '../datasources/quote_remote_data_source.dart';
import '../../domain/entities/quote.dart';
import '../../domain/repositories/quote_repository.dart';
import '../../domain/errors/failures.dart';
import 'package:dio/dio.dart';

class QuoteRepositoryImpl implements QuoteRepository {
  final QuoteRemoteDataSource remoteDataSource;

  QuoteRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Quote> getRandomQuote() async {
    try {
      return await remoteDataSource.getRandomQuote();

    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
          throw const NetworkFailure();
        case DioExceptionType.connectionTimeout:
          throw const NetworkFailure();
        case DioExceptionType.sendTimeout:
          throw const NetworkFailure();
        case DioExceptionType.receiveTimeout:
          throw const NetworkFailure();

        case DioExceptionType.badResponse:
          if (e.response?.statusCode == 404) {
            throw const NotFoundFailure();
          }

          throw const ServerFailure();

        default:
          throw const UnexpectedFailure();
      }
    } catch (e) {
      throw const UnexpectedFailure(); // non dio error
    }
  }

  @override
  Future<Quote> getQuoteById(int id) async {
    try {
      return await remoteDataSource.getQuoteById(id);
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
          throw const NetworkFailure();
        case DioExceptionType.connectionTimeout:
          throw const NetworkFailure();
        case DioExceptionType.sendTimeout:
          throw const NetworkFailure();
        case DioExceptionType.receiveTimeout:
          throw const NetworkFailure();

        case DioExceptionType.badResponse:
          if (e.response?.statusCode == 404) {
            throw const NotFoundFailure();
          }

          throw const ServerFailure();

        default:
          throw const UnexpectedFailure();
      }
    } catch (e) {
      throw const UnexpectedFailure();
    }
  }


  @override
  Future<List<Quote>> getQuotes({required int limit, required int skip}) async {
    try {
      return await remoteDataSource.getQuotes(limit: limit, skip: skip);
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
          throw const NetworkFailure();
        case DioExceptionType.connectionTimeout:
          throw const NetworkFailure();
        case DioExceptionType.sendTimeout:
          throw const NetworkFailure();
        case DioExceptionType.receiveTimeout:
          throw const NetworkFailure();

        case DioExceptionType.badResponse:
          if (e.response?.statusCode == 404) {
            throw const NotFoundFailure();
          }

          throw const ServerFailure();

        default:
          throw const UnexpectedFailure();
      }
    } catch (e) {
      throw const UnexpectedFailure();
    }
  }
}