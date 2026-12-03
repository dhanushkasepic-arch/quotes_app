import '../datasources/quote_remote_data_source.dart';
import '../../domain/entities/quote.dart';
import '../../domain/repositories/quote_repository.dart';
import '../../core/errors/exception_to_failure.dart';

class QuoteRepositoryImpl implements QuoteRepository {
  final QuoteRemoteDataSource remoteDataSource;

  QuoteRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Quote> getRandomQuote() async {
    try {
      return await remoteDataSource.getRandomQuote();
    } catch (e) {
      throw mapExceptionToFailure(e);
    }
  }

  @override
  Future<Quote> getQuoteById(int id) async {
    try {
      return await remoteDataSource.getQuoteById(id);
    } catch (e) {
      throw mapExceptionToFailure(e);
    }
  }

  @override
  Future<List<Quote>> getQuotes({required int limit, required int skip}) async {
    try {
      return await remoteDataSource.getQuotes(limit: limit, skip: skip);
    } catch (e) {
      throw mapExceptionToFailure(e);
    }
  }
}
