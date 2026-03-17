import 'package:hive/hive.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_recommendation.dart';

part 'movie_recommendation_model.g.dart';

@HiveType(typeId: 2)
class MovieRecommendationModel extends MovieRecommendation {
  @HiveField(0)
  final int recId;

  @HiveField(1)
  final String recBackdropPath;

  const MovieRecommendationModel({
    required this.recId,
    required this.recBackdropPath,
  }) : super(id: recId, backdropPath: recBackdropPath);

  factory MovieRecommendationModel.fromJson(Map<String, dynamic> json) {
    return MovieRecommendationModel(
      recId: json['id'],
      recBackdropPath: json['backdrop_path'] ?? '',
    );
  }
}
