import 'package:equatable/equatable.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_genres.dart';

class MovieDetails extends Equatable {
  final int id;
  final String title;
  final String overview;
  final String releaseDate;
  final String backdropPath;
  final int runtime;
  final double voteAverage;
  final List<MovieGenres> genres;

  const MovieDetails({
    required this.id,
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.backdropPath,
    required this.runtime,
    required this.voteAverage,
    required this.genres,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    overview,
    releaseDate,
    backdropPath,
    runtime,
    voteAverage,
    genres,
  ];
}
