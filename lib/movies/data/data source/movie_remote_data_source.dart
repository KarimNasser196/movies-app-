import 'package:dio/dio.dart';
import 'package:movies_app_clean_architecture/core/error/exceptions.dart';
import 'package:movies_app_clean_architecture/core/network/error_message_model.dart';
import 'package:movies_app_clean_architecture/core/utils/app_constants.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_details_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_recommendation_model.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_details_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_recommendation_usecase.dart';

abstract class BaseMovieRemoteDataSource {
  Future<List<MovieModel>> getNowPlayingMovies();
  Future<List<MovieModel>> getPopularMovies();
  Future<List<MovieModel>> getTopRatedMovies();
  Future<MovieDetailsModel> getMovieDetails(MovieDetailsParams params);
  Future<List<MovieRecommendationModel>> getMovieRecommendations(
    MovieRecommendationParams params,
  );
}

class MovieRemoteDataSource extends BaseMovieRemoteDataSource {
  @override
  Future<List<MovieModel>> getNowPlayingMovies() async {
    final response = await Dio().get(AppConstants.nowPlayingMoviesPath);
    if (response.statusCode == 200) {
      return List<MovieModel>.from(
        (response.data['results'] as List).map((e) => MovieModel.fromJson(e)),
      );
    } else {
      throw ServerException(ErrorMessageModel.fromMap(response.data));
    }
  }

  @override
  Future<List<MovieModel>> getPopularMovies() async {
    final response = await Dio().get(AppConstants.popularMoviesPath);
    if (response.statusCode == 200) {
      return List<MovieModel>.from(
        (response.data['results'] as List).map((e) => MovieModel.fromJson(e)),
      );
    } else {
      throw ServerException(ErrorMessageModel.fromMap(response.data));
    }
  }

  @override
  Future<List<MovieModel>> getTopRatedMovies() async {
    final response = await Dio().get(AppConstants.topRatedMoviesPath);
    if (response.statusCode == 200) {
      return List<MovieModel>.from(
        (response.data['results'] as List).map((e) => MovieModel.fromJson(e)),
      );
    } else {
      throw ServerException(ErrorMessageModel.fromMap(response.data));
    }
  }

  @override
  Future<MovieDetailsModel> getMovieDetails(MovieDetailsParams params) async {
    final response = await Dio().get(
      AppConstants.getMovieDetailsPath(params.movieId),
    );
    if (response.statusCode == 200) {
      return MovieDetailsModel.fromJson(response.data);
    } else {
      throw ServerException(ErrorMessageModel.fromMap(response.data));
    }
  }

  @override
  Future<List<MovieRecommendationModel>> getMovieRecommendations(
    MovieRecommendationParams params,
  ) async {
    final response = await Dio().get(
      AppConstants.getMovieRecommendationsPath(params.movieId),
    );
    if (response.statusCode == 200) {
      return List<MovieRecommendationModel>.from(
        (response.data['results'] as List).map(
          (e) => MovieRecommendationModel.fromJson(e),
        ),
      );
    } else {
      throw ServerException(ErrorMessageModel.fromMap(response.data));
    }
  }
}
