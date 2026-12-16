import 'package:material_ui/material_ui.dart';

class PosterImage extends StatelessWidget {
  const PosterImage({super.key, required this.url, this.height, this.width});

  final String? url;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final imageUrl = url;
    if (imageUrl == null) return Icon(Icons.movie, size: 40);

    return Image.network(
      imageUrl,
      height: height,
      width: width,
      fit: BoxFit.cover,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (context, error, stackTrace) =>
          Icon(Icons.broken_image, size: 40),
    );
  }
}
