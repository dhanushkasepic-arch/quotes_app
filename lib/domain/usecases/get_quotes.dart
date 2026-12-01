import '../entities/quote.dart';
import '../repositories/quote_repository.dart';


class GetQuotes {
  final QuoteRepository repository;

  GetQuotes({required this.repository});

  Future<List<Quote>> call({required int limit, required int skip}) {
    return repository.getQuotes(limit: limit, skip: skip);
  }
}