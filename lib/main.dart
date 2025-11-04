import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_router_app/details_screen.dart';
import 'package:my_router_app/home_screen.dart';
import 'package:my_router_app/widgets/scaffold_with_navbar.dart';

void main() {
  runApp(MainApp());
}

final _routerKey = GlobalKey<NavigatorState>(debugLabel: "root");
final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: "shell");

class MainApp extends StatelessWidget {
  MainApp({super.key});
  final GoRouter _router = GoRouter(
    navigatorKey: _routerKey,
    initialLocation: '/a',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, state) => HomeScreen(),

        routes: <RouteBase>[
          GoRoute(
            path: 'details/:detailId',
            builder: (BuildContext context, GoRouterState state) =>
                DetailsScreen(id: state.pathParameters["detailId"]!),
          ),
        ],
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,

        builder: (context, state, child) => ScaffoldWithNavbar(child: child),
        routes: [
          GoRoute(
            path: "/a",
            builder: (BuildContext context, GoRouterState state) =>
                Placeholder(color: Colors.orange),
          ),
          GoRoute(
            path: "/b",
            builder: (BuildContext context, GoRouterState state) =>
                Placeholder(color: Colors.blue),
          ),
          GoRoute(
            path: "/c",
            builder: (BuildContext context, GoRouterState state) =>
                Placeholder(),
          ),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _router);
  }
}
