import 'package:hive_flutter/hive_flutter.dart';
import 'package:movies_app_clean_architecture/core/error/exceptions.dart';
import 'package:movies_app_clean_architecture/core/utils/hive_constants.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_details_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_recommendation_model.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_details_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_recommendation_usecase.dart';

abstract class BaseMovieLocalDataSource {
  // Getters — throw LocalDatabaseException on miss or expired cache
  Future<List<MovieModel>> getNowPlayingMovies();
  Future<List<MovieModel>> getPopularMovies();
  Future<List<MovieModel>> getTopRatedMovies();
  Future<MovieDetailsModel> getMovieDetails(MovieDetailsParams params);
  Future<List<MovieRecommendationModel>> getMovieRecommendations(
    MovieRecommendationParams params,
  );

  // Savers
  Future<void> saveNowPlayingMovies(List<MovieModel> movies);
  Future<void> savePopularMovies(List<MovieModel> movies);
  Future<void> saveTopRatedMovies(List<MovieModel> movies);
  Future<void> saveMovieDetails(MovieDetailsModel details);
  Future<void> saveMovieRecommendations(
    int movieId,
    List<MovieRecommendationModel> recommendations,
  );
}

class MovieLocalDataSource extends BaseMovieLocalDataSource {
  // ─── private helpers ────────────────────────────────────────────────────────

  bool _isCacheValid(String timestampKey) {
    final box = Hive.box<int>(HiveConstants.cacheTimestampBox);
    final savedAt = box.get(timestampKey);
    if (savedAt == null) return false;
    final elapsed = DateTime.now().millisecondsSinceEpoch - savedAt;
    return elapsed < HiveConstants.cacheDurationMs;
  }

  Future<void> _saveTimestamp(String key) async {
    final box = Hive.box<int>(HiveConstants.cacheTimestampBox);
    await box.put(key, DateTime.now().millisecondsSinceEpoch);
  }

  // ─── now playing ────────────────────────────────────────────────────────────

  @override
  Future<List<MovieModel>> getNowPlayingMovies() async {
    if (!_isCacheValid(HiveConstants.nowPlayingTimestampKey)) {
      throw LocalDatabaseException('Now Playing cache expired or missing.');
    }
    final box = Hive.box<MovieModel>(HiveConstants.nowPlayingBox);
    if (box.isEmpty) {
      throw LocalDatabaseException('No cached Now Playing movies.');
    }
    return box.values.toList();
  }

  @override
  Future<void> saveNowPlayingMovies(List<MovieModel> movies) async {
    final box = Hive.box<MovieModel>(HiveConstants.nowPlayingBox);
    await box.clear();
    await box.addAll(movies);
    await _saveTimestamp(HiveConstants.nowPlayingTimestampKey);
  }

  // ─── popular ────────────────────────────────────────────────────────────────

  @override
  Future<List<MovieModel>> getPopularMovies() async {
    if (!_isCacheValid(HiveConstants.popularTimestampKey)) {
      throw LocalDatabaseException('Popular movies cache expired or missing.');
    }
    final box = Hive.box<MovieModel>(HiveConstants.popularMoviesBox);
    if (box.isEmpty) {
      throw LocalDatabaseException('No cached Popular movies.');
    }
    return box.values.toList();
  }

  @override
  Future<void> savePopularMovies(List<MovieModel> movies) async {
    final box = Hive.box<MovieModel>(HiveConstants.popularMoviesBox);
    await box.clear();
    await box.addAll(movies);
    await _saveTimestamp(HiveConstants.popularTimestampKey);
  }

  // ─── top rated ──────────────────────────────────────────────────────────────

  @override
  Future<List<MovieModel>> getTopRatedMovies() async {
    if (!_isCacheValid(HiveConstants.topRatedTimestampKey)) {
      throw LocalDatabaseException('Top Rated cache expired or missing.');
    }
    final box = Hive.box<MovieModel>(HiveConstants.topRatedMoviesBox);
    if (box.isEmpty) {
      throw LocalDatabaseException('No cached Top Rated movies.');
    }
    return box.values.toList();
  }

  @override
  Future<void> saveTopRatedMovies(List<MovieModel> movies) async {
    final box = Hive.box<MovieModel>(HiveConstants.topRatedMoviesBox);
    await box.clear();
    await box.addAll(movies);
    await _saveTimestamp(HiveConstants.topRatedTimestampKey);
  }

  // ─── movie details ──────────────────────────────────────────────────────────

  @override
  Future<MovieDetailsModel> getMovieDetails(MovieDetailsParams params) async {
    final tsKey = HiveConstants.movieDetailsTimestampKey(params.movieId);
    if (!_isCacheValid(tsKey)) {
      throw LocalDatabaseException(
        'Movie details cache expired or missing for id ${params.movieId}.',
      );
    }
    final box = Hive.box<MovieDetailsModel>(HiveConstants.movieDetailsBox);
    final details = box.get(params.movieId);
    if (details == null) {
      throw LocalDatabaseException(
        'No cached details for movie id ${params.movieId}.',
      );
    }
    return details;
  }

  @override
  Future<void> saveMovieDetails(MovieDetailsModel details) async {
    final box = Hive.box<MovieDetailsModel>(HiveConstants.movieDetailsBox);
    await box.put(details.detailId, details);
    await _saveTimestamp(
      HiveConstants.movieDetailsTimestampKey(details.detailId),
    );
  }

  // ─── recommendations ────────────────────────────────────────────────────────

  @override
  Future<List<MovieRecommendationModel>> getMovieRecommendations(
    MovieRecommendationParams params,
  ) async {
    final tsKey = HiveConstants.movieRecommendationsTimestampKey(
      params.movieId,
    );
    if (!_isCacheValid(tsKey)) {
      throw LocalDatabaseException(
        'Recommendations cache expired or missing for id ${params.movieId}.',
      );
    }
    final box = Hive.box<MovieRecommendationModel>(
      HiveConstants.movieRecommendationsBox,
    );
    final recs = box.values.where((r) => r.recId == params.movieId).toList();
    // We store recommendations keyed by "movieId_index", check if any exist
    final keyed = <MovieRecommendationModel>[];
    int i = 0;
    while (true) {
      final item = box.get('${params.movieId}_$i');
      if (item == null) break;
      keyed.add(item);
      i++;
    }
    if (keyed.isEmpty) {
      throw LocalDatabaseException(
        'No cached recommendations for movie id ${params.movieId}.',
      );
    }
    return keyed;
  }

  @override
  Future<void> saveMovieRecommendations(
    int movieId,
    List<MovieRecommendationModel> recommendations,
  ) async {
    final box = Hive.box<MovieRecommendationModel>(
      HiveConstants.movieRecommendationsBox,
    );
    // Clear old entries for this movieId
    final keysToDelete =
        box.keys.where((k) => k.toString().startsWith('${movieId}_')).toList();
    await box.deleteAll(keysToDelete);

    // Save new entries keyed as "movieId_index"
    for (int i = 0; i < recommendations.length; i++) {
      await box.put('${movieId}_$i', recommendations[i]);
    }
    await _saveTimestamp(
      HiveConstants.movieRecommendationsTimestampKey(movieId),
    );
  }
}
