import 'package:dio/dio.dart';
import '../models/quote_model.dart';

class QuoteRemoteDataSource {
  final Dio dio;

  QuoteRemoteDataSource({required this.dio});

  Future<QuoteModel> getRandomQuote() async {
    final response = await dio.get('/quotes/random');

    return QuoteModel.fromJson(response.data);
  }


  Future<QuoteModel> getQuoteById(int id) async {
    final response = await dio.get('/quotes/$id');

    return QuoteModel.fromJson(response.data);
  }

  Future<List<QuoteModel>> getQuotes({
    required int limit,
    required int skip,
  }) async {

    // Sends a GET request to /quotes with PAGINATION parameters.
    // Dio converts these parameters into URL query parameters.
    // Example: /quotes?limit=10&skip=0

    final response = await dio.get(
      '/quotes',
      queryParameters: {'limit': limit, 'skip': skip},
    );
    print(response.data);

    // Extracts the list of quote OBJECTS  from the API response
    // this response also contains more information like total,skip, and limit

    final quotes = response.data['quotes'] as List<dynamic>;

    // arrives as JSON MAP --> QuoteModel Object
    // toList() collects the objects into a List<QuoteModel>.

    return quotes.map((json) => QuoteModel.fromJson(json)).toList();
  }

// Note how model is used instead of quote

// Liskov Substitution Principle (LSP):
// QuoteModel extends Quote and can be used wherever a Quote is expected.
// It adds JSON conversion functionality without changing the expected
// behaviour of the Quote entity.


}
