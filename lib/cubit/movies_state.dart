import '../models/movie.dart';

abstract class MoviesState {}

class MoviesInitialState extends MoviesState {}

class MoviesLoadingState extends MoviesState {}

class MoviesSuccessState extends MoviesState {
  final List<Movie> movies;
  MoviesSuccessState(this.movies);
}

class MoviesErrorState extends MoviesState {
  final String errorMessage;
  MoviesErrorState(this.errorMessage);
}
