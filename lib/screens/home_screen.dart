import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/theme_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/movies_provider.dart';
import '../widgets/error_view.dart';
import '../widgets/movie_search_field.dart';
import '../widgets/movies_grid.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movies = ref.watch(moviesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Movies'),
        actions: [
          IconButton(
            icon: Icon(Icons.smart_toy),
            onPressed: () => context.push('/assistant'),
          ),
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () => context.push('/favorites'),
          ),
          IconButton(
            icon: Icon(Icons.brightness_6),
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) context.go('/login');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          MovieSearchField(),
          Expanded(
            child: movies.when(
              skipLoadingOnRefresh: false,
              skipLoadingOnReload: false,
              loading: () => Center(child: CircularProgressIndicator()),
              error: (error, stack) => ErrorView(
                message: '$error',
                onRetry: () => ref.invalidate(moviesProvider),
              ),
              data: (data) => data.movies.isEmpty
                  ? Center(child: Text('No movies found'))
                  : MoviesGrid(data: data),
            ),
          ),
        ],
      ),
    );
  }
}
