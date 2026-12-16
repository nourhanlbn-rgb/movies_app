import 'package:dio/dio.dart';

import '../models/movie.dart';

const _tmdbToken = String.fromEnvironment('TMDB_TOKEN');

class MovieService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      headers: {'Authorization': 'Bearer $_tmdbToken'},
    ),
  );

  Future<List<Movie>> getMovies({int page = 1, String query = ''}) async {
    try {
      final response = await _dio.get(
        query.isEmpty ? '/movie/popular' : '/search/movie',
        queryParameters: {'page': page, if (query.isNotEmpty) 'query': query},
      );
      final results = response.data['results'] as List;
      return results
          .map((item) => Movie.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _message(e);
    }
  }

  String _message(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionError => 'No internet connection',
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout => 'The connection is too slow',
      DioExceptionType.badResponse =>
        'Server error (${e.response?.statusCode})',
      _ => 'Something went wrong',
    };
  }
}
