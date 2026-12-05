
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

// Configuration

// Network
import '../../core/network/dio_client.dart';
import '../../core/network/auth_dio_client.dart';

// Storage
import '../../core/storage/token_storage.dart';

// Data sources
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/datasources/quote_remote_data_source.dart';

// Repositories
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/quote_repository_impl.dart';

// Domain contracts
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/quote_repository.dart';

// Use cases
import '../../domain/usecases/check_session_use_case.dart';
import '../../domain/usecases/get_quote_by_id.dart';
import '../../domain/usecases/get_quotes.dart';
import '../../domain/usecases/get_random_quote.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_use_case.dart';
import '../../domain/usecases/register_usecase.dart';

// BLoCs
import '../../presentation/bloc/login/login_bloc.dart';
import '../../presentation/bloc/register/register_bloc.dart';
import '../../presentation/bloc/session/session_bloc.dart';
import '../../presentation/bloc/random_quote/random_quote_bloc.dart';
import '../../presentation/bloc/quotes/quotes_bloc.dart';
import '../../presentation/bloc/quote_details/quote_details_bloc.dart';

// GetIt.instance gives us the GetIt service locator.
// sl is our reference to it. It stands for Service Locator.
// We'll use sl to register dependencies and retrieve them later.

final sl = GetIt.instance;

Future<void> init() async {

  // --------------------------------------------------
  // Secure storage
  // --------------------------------------------------

  // Register the underlying secure storage.
  sl.registerLazySingleton<FlutterSecureStorage>(
        () => const FlutterSecureStorage(),
  );

  // Register our token storage wrapper.
  sl.registerLazySingleton<TokenStorage>(
        () => TokenStorage(storage: sl()),
  );

  // --------------------------------------------------
  // Network clients
  // --------------------------------------------------

  // General Dio client for the DummyJSON API.
  sl.registerSingleton<DioClient>(
    DioClient(baseUrl: 'https://dummyjson.com'),
  );

  // Register its Dio instance.
  sl.registerSingleton<Dio>(
    sl<DioClient>().dio,
  );

// Auth Dio client for our own Shelf backend.
  sl.registerLazySingleton<AuthDioClient>(
        () => AuthDioClient(
      baseUrl: 'http://10.0.2.2:8080',
      tokenStorage: sl(),
    ),
  );

  // --------------------------------------------------
  // Data sources
  // --------------------------------------------------

  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(
      dio: sl<AuthDioClient>().dio,
    ),
  );

  sl.registerLazySingleton<QuoteRemoteDataSource>(
        () => QuoteRemoteDataSource(
      dio: sl<Dio>(),
    ),
  );

  // --------------------------------------------------
  // Repositories
  // --------------------------------------------------

  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      authRemoteDataSource: sl(),
      tokenStorage: sl(),
    ),
  );

  sl.registerLazySingleton<QuoteRepository>(
        () => QuoteRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // --------------------------------------------------
  // Use cases
  // --------------------------------------------------

  sl.registerLazySingleton<LoginUseCase>(
        () => LoginUseCase(authRepository: sl()),
  );

  sl.registerLazySingleton<RegisterUseCase>(
        () => RegisterUseCase(authRepository: sl()),
  );

  sl.registerLazySingleton<CheckSessionUseCase>(
        () => CheckSessionUseCase(authRepository: sl()),
  );

  sl.registerLazySingleton<LogoutUseCase>(
        () => LogoutUseCase(authRepository: sl()),
  );

  sl.registerLazySingleton<GetRandomQuote>(
        () => GetRandomQuote(repository: sl()),
  );

  sl.registerLazySingleton<GetQuotes>(
        () => GetQuotes(repository: sl()),
  );

  sl.registerLazySingleton<GetQuoteById>(
        () => GetQuoteById(repository: sl()),
  );

  // --------------------------------------------------
  // BLoCs
  // --------------------------------------------------

  sl.registerFactory<LoginBloc>(
        () => LoginBloc(loginUseCase: sl()),
  );

  sl.registerFactory<RegisterBloc>(
        () => RegisterBloc(registerUseCase: sl()),
  );

  sl.registerFactory<SessionBloc>(
        () => SessionBloc(
      checkSessionUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  sl.registerFactory<RandomQuoteBloc>(
        () => RandomQuoteBloc(getRandomQuote: sl()),
  );

  sl.registerFactory<QuotesBloc>(
        () => QuotesBloc(getQuotes: sl()),
  );

  sl.registerFactory<QuoteDetailsBloc>(
        () => QuoteDetailsBloc(getQuoteById: sl()),
  );
}
