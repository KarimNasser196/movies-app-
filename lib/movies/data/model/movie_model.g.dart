// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovieModelAdapter extends TypeAdapter<MovieModel> {
  @override
  final int typeId = 0;

  @override
  MovieModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovieModel(
      movieId: fields[0] as int,
      movieTitle: fields[1] as String,
      movieOverview: fields[2] as String,
      movieBackdropPath: fields[3] as String,
      movieGenreIds: (fields[4] as List).cast<int>(),
      movieVoteAverage: fields[5] as double,
      movieReleaseDate: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MovieModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.movieId)
      ..writeByte(1)
      ..write(obj.movieTitle)
      ..writeByte(2)
      ..write(obj.movieOverview)
      ..writeByte(3)
      ..write(obj.movieBackdropPath)
      ..writeByte(4)
      ..write(obj.movieGenreIds)
      ..writeByte(5)
      ..write(obj.movieVoteAverage)
      ..writeByte(6)
      ..write(obj.movieReleaseDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
