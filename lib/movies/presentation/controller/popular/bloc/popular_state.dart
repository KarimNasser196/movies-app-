part of 'popular_bloc.dart';

sealed class PopularState extends Equatable {
  const PopularState();

  @override
  List<Object> get props => [];
}

class PopularMoviesInitialState extends PopularState {}

class PopularMoviesLoadingState extends PopularState {}

class PopularMoviesLoadedState extends PopularState {
  final List<Movie> movies;
  const PopularMoviesLoadedState(this.movies);
}

class PopularMoviesErrorState extends PopularState {
  final String message;
  const PopularMoviesErrorState(this.message);
}
