part of 'recommendation_bloc.dart';

sealed class RecommendationState extends Equatable {
  const RecommendationState();

  @override
  List<Object> get props => [];
}

final class RecommendationInitial extends RecommendationState {}

final class RecommendationLoading extends RecommendationState {}

final class RecommendationLoaded extends RecommendationState {
  final List<MovieRecommendation> recommendations;

  const RecommendationLoaded(this.recommendations);

  @override
  List<Object> get props => [recommendations];
}

final class RecommendationError extends RecommendationState {
  final String message;

  const RecommendationError(this.message);

  @override
  List<Object> get props => [message];
}
