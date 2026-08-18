import 'package:dio/dio.dart';
import '../models/movie.dart';

class ApiService {
  final Dio _dio = Dio();
  final String _apiKey = '518a27d2dfb7fae190416cc79c25d06e';
  final String _baseUrl = 'https://api.themoviedb.org/3';

  Future<List<Movie>> getPopularMovies() async {
    try {
      final response = await _dio.get(
        '$_baseUrl/movie/popular',
        queryParameters: {'api_key': _apiKey},
      );

      if (response.statusCode == 200) {
        List results = response.data['results'];
        return results.map((e) => Movie.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load movies');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
