import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    //This retrieves the current URL path.
    //    For example:
    //        - If we're on Home, location is /.
    //        - If we're on Quotes, location is /quotes.


    final int currentIndex = location == '/quotes' ? 1 : 0;
    // Above Uses Dart's ternary operator:
    //      condition ? valueIfTrue : valueIfFalse
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Quotes'),
        ],
        onTap: (index) {
          if (index == 0) {
            context.go('/');
          } else if (index == 1) {
            context.go('/quotes');
          }
        },
      ),
    );
  }
}
