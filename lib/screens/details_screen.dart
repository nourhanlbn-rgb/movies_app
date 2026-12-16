import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/favorites_provider.dart';
import '../models/movie.dart';

class DetailsScreen extends ConsumerWidget {
  const DetailsScreen({super.key, required this.movie});
  final Movie movie;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = movie.posterUrl;
    final isFavorite = ref
        .watch(favoritesProvider)
        .any((m) => m.id == movie.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: () => ref.read(favoritesProvider.notifier).toggle(movie),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          if (url != null)
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Hero(
                  tag: 'poster-${movie.id}',
                  child: Image.network(
                    url,
                    height: 400,
                    width: double.infinity,
                  ),
                ),
                Chip(label: Text('⭐ ${movie.rating.toStringAsFixed(1)}')),
              ],
            ),
          SizedBox(height: 16),
          Text(movie.title, style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 8),
          Text(movie.overview),
        ],
      ),
    );
  }
}
