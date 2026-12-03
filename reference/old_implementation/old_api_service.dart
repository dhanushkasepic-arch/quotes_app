//import 'package:dio/dio.dart';

//import 'data/models/quote_model.dart';

// class ApiService {
//   final Dio dio;
//
//   ApiService({required this.dio});
//
//   Future<Quote> getRandomQuote() async {
//     final response = await dio.get('/quotes/random'); //dio gets quote
//
//     return QuoteModel.fromJson(response.data); // returns a quote object
//     // using response.data
//   }
//
//   Future<List<Quote>> getAllQuotes() async {
//     final response = await dio.get('/quotes'); //Dio retrieves the response.
//
//     final quotes =
//         response.data['quotes']; //We extract the quotes list from the response.
//
//     final quoteObjects = quotes.map<Quote>((json) {
//       //.map() converts each Map into a Quote object.
//       return QuoteModel.fromJson(json);
//     }).toList(); //.toList() collects those objects into a List.
//     return quoteObjects; //return sends the completed list back to whoever called the method.
//   }
//
//   Future<Quote> getQuoteById(int id) async {
//     final response = await dio.get('/quotes/$id');
//
//     return QuoteModel.fromJson(response.data);
//   }
// }

// final Dio dio = Dio(
// BaseOptions(baseUrl: 'https://dummyjson.com'),
// );
// --- we could assign the base URL in the api service,
// ----but we plan on providing it a dio

//   ApiService({required this.dio});
//
//   Future<Quote> getRandomQuote() async {
//     final response = await dio.get('/quotes/random'); //dio gets quote
//
//     return Quote.fromJson(response.data); // returns a quote object
//     // using response.data
//   }
// }
