import 'package:dio/dio.dart';

const _geminiKey = String.fromEnvironment('GEMINI_KEY');

class AiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 90),
      headers: {'x-goog-api-key': _geminiKey},
    ),
  );

  Future<String> ask(String prompt) async {
    try {
      final response = await _dio.post(
        '/models/gemini-flash-lite-latest:generateContent',
        data: {
          'systemInstruction': {
            'parts': [
              {
                'text':
                    'You are a movie recommendation assistant. '
                    'Reply briefly with up to 5 movies and one line about each.',
              },
            ],
          },
          'contents': [
            {
              'parts': [
                {'text': prompt},
              ],
            },
          ],
        },
      );
      return response.data['candidates'][0]['content']['parts'][0]['text']
          as String;
    } on DioException catch (e) {
      throw _message(e);
    }
  }

  String _message(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionError => 'No internet connection',
      DioExceptionType.connectionTimeout => 'Could not reach the server',
      DioExceptionType.receiveTimeout => 'The server took too long to answer',
      DioExceptionType.badResponse =>
        'Server error (${e.response?.statusCode})',
      _ => 'Something went wrong (${e.type.name})',
    };
  }
}
