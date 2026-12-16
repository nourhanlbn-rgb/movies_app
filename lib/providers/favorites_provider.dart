import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/movie.dart';
import 'auth_provider.dart';

final favoritesProvider = NotifierProvider<FavoritesNotifier, List<Movie>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends Notifier<List<Movie>> {
  @override
  List<Movie> build() => ref.read(storageProvider).getFavorites();

  Future<void> toggle(Movie movie) async {
    final exists = state.any((m) => m.id == movie.id);
    state = exists
        ? state.where((m) => m.id != movie.id).toList()
        : [...state, movie];
    await ref.read(storageProvider).saveFavorites(state);
  }
}
