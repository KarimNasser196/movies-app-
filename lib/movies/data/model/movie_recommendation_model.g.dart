// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_recommendation_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovieRecommendationModelAdapter
    extends TypeAdapter<MovieRecommendationModel> {
  @override
  final int typeId = 2;

  @override
  MovieRecommendationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovieRecommendationModel(
      recId: fields[0] as int,
      recBackdropPath: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MovieRecommendationModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.recId)
      ..writeByte(1)
      ..write(obj.recBackdropPath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieRecommendationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
