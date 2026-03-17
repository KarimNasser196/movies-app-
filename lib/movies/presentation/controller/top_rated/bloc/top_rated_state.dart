part of 'top_rated_bloc.dart';

sealed class TopRatedState extends Equatable {
  const TopRatedState();

  @override
  List<Object> get props => [];
}

class TopRatedMoviesInitialState extends TopRatedState {}

class TopRatedMoviesLoadingState extends TopRatedState {}

class TopRatedMoviesLoadedState extends TopRatedState {
  final List<Movie> movies;
  const TopRatedMoviesLoadedState(this.movies);
}

class TopRatedMoviesErrorState extends TopRatedState {
  final String message;
  const TopRatedMoviesErrorState(this.message);
}
