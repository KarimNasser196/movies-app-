part of 'movie_details_bloc.dart';

sealed class MovieDetailsState extends Equatable {
  const MovieDetailsState();

  @override
  List<Object> get props => [];
}

final class MovieDetailsInitial extends MovieDetailsState {}

final class MovieDetailsLoading extends MovieDetailsState {}

final class MovieDetailsLoaded extends MovieDetailsState {
  final MovieDetails movieDetails;

  const MovieDetailsLoaded(this.movieDetails);
}

final class MovieDetailsError extends MovieDetailsState {
  final String message;
  const MovieDetailsError(this.message);
}
