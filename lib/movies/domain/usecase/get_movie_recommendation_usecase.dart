import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/core/error/failure.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_recommendation.dart';
import 'package:movies_app_clean_architecture/movies/domain/repository/base_movies_repository.dart';

class GetMovieRecommendationsUseCase
    extends BaseUseCase<List<MovieRecommendation>, MovieRecommendationParams> {
  /// Use case for fetching movie recommendations based on movie details.
  final BaseMoviesRepository repository;

  GetMovieRecommendationsUseCase(this.repository);

  @override
  Future<Either<Failure, List<MovieRecommendation>>> call(
    MovieRecommendationParams params,
  ) async {
    return await repository.getMovieRecommendations(params);
  }
}

class MovieRecommendationParams extends Equatable {
  final int movieId;

  /// Parameters required to fetch movie recommendations.
  /// This includes the movie ID for which recommendations are requested.
  const MovieRecommendationParams(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
