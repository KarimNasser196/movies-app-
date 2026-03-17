import 'package:movies_app_clean_architecture/movies/domain/entities/movie_genres.dart';

class GenresModel extends MovieGenres {
  const GenresModel({required super.id, required super.name});

  factory GenresModel.fromJson(Map<String, dynamic> json) {
    return GenresModel(id: json['id'], name: json['name']);
  }
}
