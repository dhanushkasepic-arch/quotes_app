import '../entities/quote.dart';
import '../repositories/quote_repository.dart';

class GetRandomQuote{

  // give the usecase access to the repository
  final QuoteRepository repository;

  GetRandomQuote({required this.repository}); //constructor injection


  // by naming the method call(), Dart lets us invoke the use case object like a function
  Future<Quote> call() {
    return repository.getRandomQuote();
  }
}