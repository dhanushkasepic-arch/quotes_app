import 'package:go_router/go_router.dart';

import '../pages/quote_details_page.dart';
import '../pages/quotes_page.dart';
import '../pages/random_quote_page.dart';
import '../layouts/app_shell.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const RandomQuotePage(),
          // context =>the current BuildContext.
          //state => contains information about the current route, such as path parameters.
        ),

        GoRoute(
          path: '/quotes',
          builder: (context, state) => const QuotesPage(),
        ),
      ],
    ),

    GoRoute(
      path: '/quotes/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return QuoteDetailsPage(id: id);
      },
    ),
  ],
);
