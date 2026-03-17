part of 'recommendation_bloc.dart';

sealed class RecommendationEvent extends Equatable {
  const RecommendationEvent();

  @override
  List<Object> get props => [];
}

class GetMovieRecommendations extends RecommendationEvent {
  final int id;

  const GetMovieRecommendations(this.id);

  @override
  List<Object> get props => [id];
}
