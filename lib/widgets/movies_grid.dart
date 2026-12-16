import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/movies_provider.dart';
import 'movie_card.dart';

class MoviesGrid extends ConsumerStatefulWidget {
  const MoviesGrid({super.key, required this.data});

  final MoviesState data;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MoviesGridState();
}

class _MoviesGridState extends ConsumerState<MoviesGrid> {
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  void _onScroll() {
    if (!mounted || !_controller.hasClients) return;
    if (_controller.position.extentAfter < 300 && widget.data.error == null) {
      _loadMore();
    }
  }

  void _loadMore() => ref.read(moviesProvider.notifier).loadMore();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    WidgetsBinding.instance.addPostFrameCallback((_) => _onScroll());

    return Column(
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.refresh(moviesProvider.future),
            child: GridView.builder(
              controller: _controller,
              physics: AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(12),
              gridDelegate: movieGridDelegate,
              itemCount: data.movies.length,
              itemBuilder: (context, index) =>
                  MovieCard(movie: data.movies[index]),
            ),
          ),
        ),
        if (data.isLoadingMore) LinearProgressIndicator(),
        if (data.error != null)
          TextButton(
            onPressed: _loadMore,
            child: Text('${data.error} - Retry'),
          ),
      ],
    );
  }
}
