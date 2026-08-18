import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session_api/services/movie_service.dart';
//import '../services/api_service.dart';
import 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  final ApiService _apiService = ApiService();

  MoviesCubit() : super(MoviesInitialState());

  void fetchMovies() async {
    emit(MoviesLoadingState());
    try {
      final movies = await _apiService.getPopularMovies();
      emit(MoviesSuccessState(movies));
    } catch (e) {
      emit(MoviesErrorState(e.toString()));
    }
  }
}
