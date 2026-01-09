import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'screens/screen_a.dart';
import 'screens/screen_b.dart';
import 'screens/screen_c.dart';
import 'blocs/hashtag_bloc.dart';

void main() {
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ScreenA(),
    ),
    GoRoute(
      path: '/screenB',
      builder: (context, state) {
        final Map<String, dynamic>? extra = state.extra as Map<String, dynamic>?;
        return ScreenB(
          phrase: extra?['phrase'],
          hashtags: extra?['hashtags'],
        );
      },
    ),
    GoRoute(
      path: '/screenC',
      builder: (context, state) => const ScreenC(),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HashtagBloc(),
      child: MaterialApp.router(
        title: 'Hashtag Navigation',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        routerConfig: _router,
      ),
    );
  }
}
