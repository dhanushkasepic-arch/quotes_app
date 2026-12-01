// import 'package:flutter/material.dart';
//
// import 'package:dio/dio.dart';
// import 'data/datasources/quote_remote_data_source.dart';
//
// void main() {
//   final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));

  //final apiService = ApiService(dio: dio);

  // apiService.getQuoteById(2).then((response)
  //   print('Quote ID: ${response.id}');
  //   print('Quote: ${response.quote}');
  //   print('Author: ${response.author}');

//
//   final dataSource = QuoteRemoteDataSource(dio: dio);
//
//   dataSource.getQuotes(limit: 1, skip: 7);
//
//
//   // });
//   runApp(const MyAPP());
// }
//
// class MyAPP extends StatelessWidget {
//   const MyAPP({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.deepPurpleAccent,
//         body: SafeArea(
//           child: Container(
//             color: Colors.white,
//             child: Center(child: const Text('hey')),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
//
// import 'package:dio/dio.dart';
// import 'api_service.dart';
//
// void main() {
//   final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));
//
//   final apiService = ApiService(dio: dio);
//
//   apiService.getRandomQuote().then((response) {
//
//     //we use .then() because asynchronous instead of return Quote
//     // final quote = apiService.getRandomQuote();
//     //
//     // print(quote.id);
//     // print(quote.quote);
//     // print(quote.author);
//
//     apiService.getRandomQuote().then((quote) {
//       print('Quote ID: ${quote.id}');
//       print('Quote: ${quote.quote}');
//       print('Author: ${quote.author}');
//     });
//
//     // print(response.statusMessage);
//     //print(response.headers);
//     // print(response.requestOptions);
//     //print('Status code: ${response.statusCode}');
//     //print('Quote data: ${response.data}');
//
//     runApp(const MyAPP());
//   });
// }
//
// class MyAPP extends StatelessWidget {
//   const MyAPP({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.deepPurpleAccent,
//         body: SafeArea(
//           child: Container(
//             color: Colors.white,
//             child: Center(child: const Text('hey')),
//           ),
//         ),
//       ),
//     );
//   }
// }





// void main() {
//   runApp(const MyApp());
//
//   final dio = Dio(
//     BaseOptions(
//       baseUrl: 'https://dummyjson.com',
//     ),
//   );
//
//   final apiService = ApiService(dio: dio);
//
//   apiService.getAllQuotes().then((quotes) {
//     print('Total quotes retrieved: ${quotes.length}');
//
//     for (final quote in quotes) {
//       print('ID: ${quote.id}');
//       print('Quote: ${quote.quote}');
//       print('Author: ${quote.author}');
//       print('-------------------');
//     }
//   }).catchError((error) {
//     print('Error: $error');
//   });
// }