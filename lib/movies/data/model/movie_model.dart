import 'package:hive/hive.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie.dart';

part 'movie_model.g.dart';

@HiveType(typeId: 0)
class MovieModel extends Movie {
  @HiveField(0)
  final int movieId;

  @HiveField(1)
  final String movieTitle;

  @HiveField(2)
  final String movieOverview;

  @HiveField(3)
  final String movieBackdropPath;

  @HiveField(4)
  final List<int> movieGenreIds;

  @HiveField(5)
  final double movieVoteAverage;

  @HiveField(6)
  final String movieReleaseDate;

  const MovieModel({
    required this.movieId,
    required this.movieTitle,
    required this.movieOverview,
    required this.movieBackdropPath,
    required this.movieGenreIds,
    required this.movieVoteAverage,
    required this.movieReleaseDate,
  }) : super(
         id: movieId,
         title: movieTitle,
         overview: movieOverview,
         backdropPath: movieBackdropPath,
         genreIds: movieGenreIds,
         voteAverage: movieVoteAverage,
         releaseDate: movieReleaseDate,
       );

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      movieId: json['id'],
      movieTitle: json['title'],
      movieOverview: json['overview'],
      movieBackdropPath: json['backdrop_path'] ?? '',
      movieGenreIds: List<int>.from(json['genre_ids'].map((e) => e)),
      movieVoteAverage: (json['vote_average'] as num).toDouble(),
      movieReleaseDate: json['release_date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': movieId,
      'title': movieTitle,
      'overview': movieOverview,
      'backdrop_path': movieBackdropPath,
      'genre_ids': movieGenreIds,
      'vote_average': movieVoteAverage,
      'release_date': movieReleaseDate,
    };
  }
}
