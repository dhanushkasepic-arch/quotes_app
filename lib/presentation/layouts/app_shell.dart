import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/session/session_bloc.dart';
import '../bloc/session/session_event.dart';

class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  //Instead of receiving a Widget child,
  // AppShell will receive a StatefulNavigationShell.

  const AppShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quotes App'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<SessionBloc>().add(
                const LogoutEvent(),
              );
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Quotes'),
        ],

        onTap: (index) {
          navigationShell.goBranch(index);
        },
      ),
    );
  }
}

//final location = GoRouterState.of(context).uri.path;

//This retrieves the current URL path.
//    For example:
//        - If we're on Home, location is /.
//        - If we're on Quotes, location is /quotes.

//final int currentIndex = location == '/quotes' ? 1 : 0;
// Above Uses Dart's ternary operator:
//      condition ? valueIfTrue : valueIfFalse
