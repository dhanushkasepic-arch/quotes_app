import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../presentation/bloc/session/session_state.dart';
import 'di/injection_container.dart';
import '../presentation/bloc/session/session_bloc.dart';
import 'router/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SessionBloc>(),
      child: MaterialApp.router(
        routerConfig: appRouter,
        builder: (context, child) {
          return BlocListener<SessionBloc, SessionState>(
            listener: (context, state) {
              if (state is SessionUnauthenticatedState) {
                final currentLocation =
                    appRouter.routeInformationProvider.value.uri.path;

                if (currentLocation != '/login' &&
                    currentLocation != '/register') {
                  appRouter.go('/login');
                }
              }
            },
            child: child!,
          );
        },
      ),
    );
  }
}
