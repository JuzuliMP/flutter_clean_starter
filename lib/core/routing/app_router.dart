import 'package:go_router/go_router.dart';
import 'package:flutter_clean_starter/features/example/presentation/screens/example_screen.dart';

class AppRouter {
  static const String example = '/';

  static GoRouter get router => GoRouter(
    initialLocation: example,
    routes: [
      GoRoute(
        path: example,
        builder: (context, state) => const ExampleScreen(),
      ),
    ],
  );
}
