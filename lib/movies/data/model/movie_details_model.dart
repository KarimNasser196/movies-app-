import 'package:hive/hive.dart';
import 'package:movies_app_clean_architecture/movies/data/model/genres_model.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_details.dart';

part 'movie_details_model.g.dart';

@HiveType(typeId: 1)
class MovieDetailsModel extends MovieDetails {
  @HiveField(0)
  final int detailId;

  @HiveField(1)
  final String detailTitle;

  @HiveField(2)
  final String detailOverview;

  @HiveField(3)
  final String detailReleaseDate;

  @HiveField(4)
  final String detailBackdropPath;

  @HiveField(5)
  final int detailRuntime;

  @HiveField(6)
  final double detailVoteAverage;

  @HiveField(7)
  final List<GenresModel> detailGenres;

  const MovieDetailsModel({
    required this.detailId,
    required this.detailTitle,
    required this.detailOverview,
    required this.detailReleaseDate,
    required this.detailBackdropPath,
    required this.detailRuntime,
    required this.detailVoteAverage,
    required this.detailGenres,
  }) : super(
         id: detailId,
         title: detailTitle,
         overview: detailOverview,
         releaseDate: detailReleaseDate,
         backdropPath: detailBackdropPath,
         runtime: detailRuntime,
         voteAverage: detailVoteAverage,
         genres: detailGenres,
       );

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailsModel(
      detailId: json['id'],
      detailTitle: json['title'],
      detailOverview: json['overview'],
      detailReleaseDate: json['release_date'] ?? '',
      detailBackdropPath: json['backdrop_path'] ?? '',
      detailRuntime: json['runtime'] ?? 0,
      detailVoteAverage: (json['vote_average'] as num).toDouble(),
      detailGenres:
          (json['genres'] as List)
              .map((genre) => GenresModel.fromJson(genre))
              .toList(),
    );
  }
}
