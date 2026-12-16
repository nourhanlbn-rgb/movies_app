import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/movie.dart';
import '../services/movie_service.dart';

final searchProvider = NotifierProvider<SearchNotifier, String>(
  SearchNotifier.new,
);

class SearchNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String value) => state = value.trim();
}

final movieServiceProvider = Provider((ref) => MovieService());

final moviesProvider = AsyncNotifierProvider<MoviesNotifier, MoviesState>(
  MoviesNotifier.new,
);

class MoviesState {
  const MoviesState({
    required this.movies,
    required this.page,
    this.hasMore = true,
    this.isLoadingMore = false,
    this.error,
  });

  final List<Movie> movies;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final String? error;
}

class MoviesNotifier extends AsyncNotifier<MoviesState> {
  @override
  FutureOr<MoviesState> build() async {
    final query = ref.watch(searchProvider);
    final movies = await ref.read(movieServiceProvider).getMovies(query: query);
    return MoviesState(movies: movies, page: 1);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasMore) return;

    state = AsyncData(
      MoviesState(
        movies: current.movies,
        page: current.page,
        isLoadingMore: true,
      ),
    );

    final query = ref.read(searchProvider);
    try {
      final next = current.page + 1;
      final newMovies = await ref
          .read(movieServiceProvider)
          .getMovies(page: next, query: query);
      if (query != ref.read(searchProvider)) return;
      state = AsyncData(
        MoviesState(
          movies: [...current.movies, ...newMovies],
          page: next,
          hasMore: newMovies.isNotEmpty && next < 500,
        ),
      );
    } catch (e) {
      if (query != ref.read(searchProvider)) return;
      state = AsyncData(
        MoviesState(movies: current.movies, page: current.page, error: '$e'),
      );
    }
  }
}
