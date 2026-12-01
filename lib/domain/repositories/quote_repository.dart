import '../entities/quote.dart';

abstract class QuoteRepository {
  Future<Quote> getRandomQuote();
  Future<Quote> getQuoteById(int id);
  Future<List<Quote>> getQuotes({required int limit, required int skip});

}