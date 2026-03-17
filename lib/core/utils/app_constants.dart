class AppConstants {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey = 'bf4b813fce122d6a9d21f7a95164fa2b';
  static const String nowPlayingMoviesPath =
      '$baseUrl/movie/now_playing?api_key=$apiKey';
  static const String popularMoviesPath =
      '$baseUrl/movie/popular?api_key=$apiKey';
  static const String topRatedMoviesPath =
      '$baseUrl/movie/top_rated?api_key=$apiKey';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static String getMovieDetailsPath(int movieId) =>
      '$baseUrl/movie/$movieId?api_key=$apiKey';
  static String getMovieRecommendationsPath(int movieId) =>
      '$baseUrl/movie/$movieId/recommendations?api_key=$apiKey';
  static String imageUrl(String path) {
    return '$imageBaseUrl$path';
  }
}
