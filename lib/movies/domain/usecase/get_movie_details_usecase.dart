import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/core/error/failure.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_details.dart';
import 'package:movies_app_clean_architecture/movies/domain/repository/base_movies_repository.dart';

class GetMovieDetailsUseCase
    extends BaseUseCase<MovieDetails, MovieDetailsParams> {
  final BaseMoviesRepository repository;

  GetMovieDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, MovieDetails>> call(MovieDetailsParams params) async {
    return await repository.getMovieDetails(params);
  }
}

class MovieDetailsParams extends Equatable {
  final int movieId;

  const MovieDetailsParams(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
