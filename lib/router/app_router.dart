
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'router_name.dart';

class AppRouter {
  static final GoRouter router =
      GoRouter(initialLocation: RouterName.splashScreen, routes: [
    GoRoute(
      path: RouterName.splashScreen,
      name: RouterName.splashScreen,
      builder: (context, state) =>  Container(
        child: Text('Splash Screen'),
      ),
    )
  ]);
}
