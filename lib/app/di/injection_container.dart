import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../config/environment_config.dart';
import '../../data/datasources/quote_remote_data_source.dart';
import '../../data/repositories/quote_repository_impl.dart';
import '../../domain/repositories/quote_repository.dart';
import '../../domain/usecases/get_quote_by_id.dart';
import '../../domain/usecases/get_quotes.dart';
import '../../domain/usecases/get_random_quote.dart';
import '../../presentation/bloc/quote_details/quote_details_bloc.dart';
import '../../presentation/bloc/quotes/quotes_bloc.dart';
import '../../presentation/bloc/random_quote/random_quote_bloc.dart';
import '../../core/network/dio_client.dart';

//GetIt.instance gives us the GetIt service locator.
//sl is our reference to it. It stands for Service Locator.
//We'll use sl to register dependencies and retrieve them later.

final sl = GetIt.instance;

Future<void> init() async {
  // Register Dio immediately as a singleton.

  sl.registerSingleton<Dio>(DioClient(baseUrl: EnvironmentConfig.baseUrl).dio);
  sl.registerLazySingleton<QuoteRemoteDataSource>(
    () => QuoteRemoteDataSource(dio: sl()),
  );

  sl.registerLazySingleton<QuoteRepository>(
    () => QuoteRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<GetRandomQuote>(
    () => GetRandomQuote(repository: sl()),
  );

  sl.registerLazySingleton<GetQuotes>(() => GetQuotes(repository: sl()));

  sl.registerLazySingleton<GetQuoteById>(() => GetQuoteById(repository: sl()));

  sl.registerFactory<RandomQuoteBloc>(
    () => RandomQuoteBloc(getRandomQuote: sl()),
  );

  sl.registerFactory<QuotesBloc>(() => QuotesBloc(getQuotes: sl()));

  sl.registerFactory<QuoteDetailsBloc>(
    () => QuoteDetailsBloc(getQuoteById: sl()),
  );
}
