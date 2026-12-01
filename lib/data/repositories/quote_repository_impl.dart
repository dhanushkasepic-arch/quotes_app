import '../datasources/quote_remote_data_source.dart';
import '../../domain/entities/quote.dart';
import '../../domain/repositories/quote_repository.dart';


class QuoteRepositoryImpl implements QuoteRepository {
  final QuoteRemoteDataSource remoteDataSource;

  QuoteRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Quote> getRandomQuote() {
    return remoteDataSource.getRandomQuote();
  }

  @override
  Future<Quote> getQuoteById(int id){
    return remoteDataSource.getQuoteById(id);
  }


  @override
  Future<List<Quote>> getQuotes({required int limit, required int skip}) {
    return remoteDataSource.getQuotes(limit: limit, skip: skip);
  }
}