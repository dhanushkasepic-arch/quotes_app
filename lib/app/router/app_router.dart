import 'package:go_router/go_router.dart';

import '../../presentation/bloc/quote_details/quote_details_bloc.dart';
import '../../presentation/pages/quote_details_page.dart';
import '../../presentation/pages/quotes_page.dart';
import '../../presentation/pages/random_quote_page.dart';
import '../../presentation/layouts/app_shell.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/quotes/quotes_bloc.dart';
import '../../presentation/bloc/login/login_bloc.dart';
import '../../presentation/bloc/register/register_bloc.dart';
import '../../presentation/pages/login_page.dart';
import '../../presentation/pages/register_page.dart';

import '../di/injection_container.dart';
import '../../presentation/bloc/random_quote/random_quote_bloc.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [

    GoRoute(
      path: '/login',
      builder: (context, state) {
        return BlocProvider(
          create: (_) => sl<LoginBloc>(),
          child: const LoginPage(),
        );
      },
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) {
        return BlocProvider(
          create: (_) => sl<RegisterBloc>(),
          child: const RegisterPage(),
        );
      },
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(navigationShell: navigationShell);
      },
      branches: [
        // Home branch
        StatefulShellBranch(
          routes: [

            GoRoute(
              path: '/',
              builder: (context, state) {
                // context =>the current BuildContext.
                //state => contains information about the current route,
                // such as path parameters.

                return BlocProvider(
                  create: (_) => sl<RandomQuoteBloc>(),
                  child: const RandomQuotePage(),
                );
              },
            ),
          ],
        ),

        // Quotes branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/quotes',
              builder: (context, state) {
                return BlocProvider(
                  create: (_) => sl<QuotesBloc>(),
                  child: const QuotesPage(),
                );
              },
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/quotes/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);

        return BlocProvider(
          create: (_) => sl<QuoteDetailsBloc>(),
          child: QuoteDetailsPage(id: id),
        );
      },
    ),
  ],
);
