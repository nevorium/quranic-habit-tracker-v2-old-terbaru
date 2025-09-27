import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// This file will contain the app's routing configuration.
// We're using GoRouter for navigation.

// The appRouterProvider will provide the GoRouter instance to the app.
// This allows us to access the router from anywhere in the app.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      // We'll define the app's routes here.
      // For now, we'll just have a single route for the home screen.
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Home Screen'),
          ),
        ),
      ),
    ],
  );
});
