import 'package:go_router/go_router.dart';
import 'package:task_project/screens/screen_a.dart';
import 'package:task_project/screens/screen_b.dart';
import 'package:task_project/screens/screen_c.dart';

class AppRoutes {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        name: 'screenA',
        path: '/',
        builder: (context, state) => ScreenA(extra: state.extra),
      ),
      GoRoute(
        name: 'screenB',
        path: '/b',
        builder: (context, state) => const ScreenB(),
      ),
      GoRoute(
        name: 'screenC',
        path: '/c',
        builder: (context, state) => const ScreenC(),
      ),
    ],
  );
}
