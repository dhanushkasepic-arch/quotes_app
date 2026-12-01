import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:quotes_app/presentation/pages/quote_details_page.dart';
import 'package:quotes_app/presentation/pages/quotes_page.dart';
import 'package:quotes_app/presentation/pages/random_quote_page.dart';

import 'data/datasources/quote_remote_data_source.dart';
import 'data/repositories/quote_repository_impl.dart';
import 'domain/usecases/get_random_quote.dart';
import 'domain/usecases/get_quotes.dart';
import 'domain/usecases/get_quote_by_id.dart';
import 'presentation/bloc/random_quote/random_quote_bloc.dart';
import 'presentation/bloc/quotes/quotes_bloc.dart';
import 'presentation/bloc/quote_details/quote_details_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));
  final remoteDataSource = QuoteRemoteDataSource(dio: dio);
  final repository = QuoteRepositoryImpl(remoteDataSource: remoteDataSource);
  final getRandomQuote = GetRandomQuote(repository: repository);
  final getQuotes = GetQuotes(repository: repository);
  final getQuoteById = GetQuoteById(repository: repository);

  runApp(
    MultiBlocProvider(
      // MultiBlocProvider makes multiple BLoCs available throughout the widget tree.
      // BlocProvider(create: ...) creates and manages each BLoC's lifecycle,
      // automatically closing it when the provider is removed.
      providers: [
        BlocProvider(
          create: (_) => RandomQuoteBloc(getRandomQuote: getRandomQuote),
        ),
        BlocProvider(create: (_) => QuotesBloc(getQuotes: getQuotes)),
        BlocProvider(
          create: (_) => QuoteDetailsBloc(getQuoteById: getQuoteById),
        ),
      ],
      child: const MyAPP(),
    ),
  );
}

class MyAPP extends StatelessWidget {
  const MyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: QuoteDetailsPage()
    );
  }
}
