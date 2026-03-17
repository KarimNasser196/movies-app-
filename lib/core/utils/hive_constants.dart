class HiveConstants {
  // Box names
  static const String nowPlayingBox = 'now_playing_movies';
  static const String popularMoviesBox = 'popular_movies';
  static const String topRatedMoviesBox = 'top_rated_movies';
  static const String movieDetailsBox = 'movie_details';
  static const String movieRecommendationsBox = 'movie_recommendations';
  static const String cacheTimestampBox = 'cache_timestamps';

  // Cache TTL: 6 hours in milliseconds
  static const int cacheDurationMs = 6 * 60 * 60 * 1000;

  // Timestamp keys
  static const String nowPlayingTimestampKey = 'now_playing_ts';
  static const String popularTimestampKey = 'popular_ts';
  static const String topRatedTimestampKey = 'top_rated_ts';
  static String movieDetailsTimestampKey(int id) => 'movie_details_ts_$id';
  static String movieRecommendationsTimestampKey(int id) =>
      'movie_recommendations_ts_$id';
}
