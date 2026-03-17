import 'package:dartz/dartz.dart';
import 'package:movies_app_clean_architecture/core/error/exceptions.dart';
import 'package:movies_app_clean_architecture/core/error/failure.dart';
import 'package:movies_app_clean_architecture/movies/data/data%20source/movie_local_data_source.dart';
import 'package:movies_app_clean_architecture/movies/data/data%20source/movie_remote_data_source.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_recommendation_model.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_details.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_recommendation.dart';
import 'package:movies_app_clean_architecture/movies/domain/repository/base_movies_repository.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_details_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_recommendation_usecase.dart';

class MovieRepository extends BaseMoviesRepository {
  final BaseMovieRemoteDataSource baseMovieRemoteDataSource;
  final BaseMovieLocalDataSource baseMovieLocalDataSource;

  MovieRepository(
    this.baseMovieRemoteDataSource,
    this.baseMovieLocalDataSource,
  );

  // ─── now playing ────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, List<Movie>>> getNowPlayingMovies() async {
    // 1. Try local cache
    try {
      final cached = await baseMovieLocalDataSource.getNowPlayingMovies();
      return Right(cached);
    } on LocalDatabaseException {
      // cache miss or expired → fall through to remote
    }

    // 2. Fetch from remote and cache
    try {
      final result = await baseMovieRemoteDataSource.getNowPlayingMovies();
      await baseMovieLocalDataSource.saveNowPlayingMovies(
        result.cast<MovieModel>(),
      );
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  // ─── popular ────────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, List<Movie>>> getPopularMovies() async {
    try {
      final cached = await baseMovieLocalDataSource.getPopularMovies();
      return Right(cached);
    } on LocalDatabaseException {
      // cache miss or expired
    }

    try {
      final result = await baseMovieRemoteDataSource.getPopularMovies();
      await baseMovieLocalDataSource.savePopularMovies(
        result.cast<MovieModel>(),
      );
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  // ─── top rated ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, List<Movie>>> getTopRatedMovies() async {
    try {
      final cached = await baseMovieLocalDataSource.getTopRatedMovies();
      return Right(cached);
    } on LocalDatabaseException {
      // cache miss or expired
    }

    try {
      final result = await baseMovieRemoteDataSource.getTopRatedMovies();
      await baseMovieLocalDataSource.saveTopRatedMovies(
        result.cast<MovieModel>(),
      );
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  // ─── movie details ──────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, MovieDetails>> getMovieDetails(
    MovieDetailsParams params,
  ) async {
    try {
      final cached = await baseMovieLocalDataSource.getMovieDetails(params);
      return Right(cached);
    } on LocalDatabaseException {
      // cache miss or expired
    }

    try {
      final result = await baseMovieRemoteDataSource.getMovieDetails(params);
      await baseMovieLocalDataSource.saveMovieDetails(result);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  // ─── recommendations ────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, List<MovieRecommendation>>> getMovieRecommendations(
    MovieRecommendationParams params,
  ) async {
    try {
      final cached = await baseMovieLocalDataSource.getMovieRecommendations(
        params,
      );
      return Right(cached);
    } on LocalDatabaseException {
      // cache miss or expired
    }

    try {
      final result = await baseMovieRemoteDataSource.getMovieRecommendations(
        params,
      );
      await baseMovieLocalDataSource.saveMovieRecommendations(
        params.movieId,
        result.cast<MovieRecommendationModel>(),
      );
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }
}
