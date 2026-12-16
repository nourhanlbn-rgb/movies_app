import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../models/movie.dart';

class FavoriteTile extends StatelessWidget {
  const FavoriteTile({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final url = movie.posterUrl;

    return InkWell(
      onTap: () => context.push('/details', extra: movie),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            SizedBox(
              width: 60,
              height: 90,
              child: url == null
                  ? const Icon(Icons.movie)
                  : Image.network(url, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(movie.title)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
