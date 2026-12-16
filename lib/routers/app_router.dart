import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/movie.dart';
import '../providers/auth_provider.dart';
import '../screens/details_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/assistant_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final loggedIn = ref.read(authProvider);
      final onLogin = state.matchedLocation == '/login';

      if (!loggedIn && !onLogin) return '/login';
      if (loggedIn && onLogin) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/assistant',
        builder: (context, state) => AssistantScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(path: '/', builder: (context, state) => HomeScreen()),
      GoRoute(
        path: '/details',
        redirect: (context, state) => state.extra is Movie ? null : '/',
        builder: (context, state) => DetailsScreen(movie: state.extra as Movie),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => FavoritesScreen(),
      ),
    ],
  );
});
