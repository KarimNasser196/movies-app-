import 'package:movies_app_clean_architecture/movies/data/model/genres_model.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_details.dart';

class MovieDetailsModel extends MovieDetails {
  const MovieDetailsModel({
    required super.id,
    required super.title,
    required super.overview,
    required super.releaseDate,
    required super.backdropPath,
    required super.runtime,
    required super.voteAverage,
    required super.genres,
  });
  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailsModel(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      releaseDate: json['release_date'],
      backdropPath: json['backdrop_path'],
      runtime: json['runtime'],
      voteAverage: (json['vote_average'] as num).toDouble(),
      genres:
          (json['genres'] as List)
              .map((genre) => GenresModel.fromJson(genre))
              .toList(),
    );
  }
}
