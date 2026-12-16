import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../models/movie.dart';

const movieGridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 180,
  childAspectRatio: 0.6,
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
);

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie});
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final url = movie.posterUrl;
    return InkWell(
      onTap: () => context.push('/details', extra: movie),
      child: Column(
        children: [
          Expanded(
            child: url == null
                ? Icon(Icons.movie, size: 60)
                : Hero(
                    tag: 'poster-${movie.id}',
                    child: Image.network(
                      url,
                      fit: BoxFit.cover,
                      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.broken_image, size: 60),
                    ),
                  ),
          ),
          Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
