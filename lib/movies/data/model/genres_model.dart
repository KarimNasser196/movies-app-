import 'package:hive/hive.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_genres.dart';

part 'genres_model.g.dart';

@HiveType(typeId: 3)
class GenresModel extends MovieGenres {
  @HiveField(0)
  final int genreId;

  @HiveField(1)
  final String genreName;

  const GenresModel({required this.genreId, required this.genreName})
    : super(id: genreId, name: genreName);

  factory GenresModel.fromJson(Map<String, dynamic> json) {
    return GenresModel(genreId: json['id'], genreName: json['name']);
  }
}
