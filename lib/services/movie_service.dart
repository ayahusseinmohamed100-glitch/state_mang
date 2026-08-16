import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieService {
  final String apiKey = '518a27d2dfb7fae190416cc79c25d06e';

  Future<List<Movie>> getPopularMovies(int page) async {
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/popular'
      '?api_key=$apiKey'
      '&language=en-US'
      '&page=$page',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List movies = data['results'];

      return movies.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception(
        'Failed to load movies. Status code: ${response.statusCode}',
      );
    }
  }
}
