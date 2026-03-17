// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_details_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovieDetailsModelAdapter extends TypeAdapter<MovieDetailsModel> {
  @override
  final int typeId = 1;

  @override
  MovieDetailsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovieDetailsModel(
      detailId: fields[0] as int,
      detailTitle: fields[1] as String,
      detailOverview: fields[2] as String,
      detailReleaseDate: fields[3] as String,
      detailBackdropPath: fields[4] as String,
      detailRuntime: fields[5] as int,
      detailVoteAverage: fields[6] as double,
      detailGenres: (fields[7] as List).cast<GenresModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, MovieDetailsModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.detailId)
      ..writeByte(1)
      ..write(obj.detailTitle)
      ..writeByte(2)
      ..write(obj.detailOverview)
      ..writeByte(3)
      ..write(obj.detailReleaseDate)
      ..writeByte(4)
      ..write(obj.detailBackdropPath)
      ..writeByte(5)
      ..write(obj.detailRuntime)
      ..writeByte(6)
      ..write(obj.detailVoteAverage)
      ..writeByte(7)
      ..write(obj.detailGenres);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieDetailsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
