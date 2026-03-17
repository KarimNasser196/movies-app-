import 'package:get_it/get_it.dart';
import 'package:movies_app_clean_architecture/movies/data/data%20source/movie_local_data_source.dart';
import 'package:movies_app_clean_architecture/movies/data/data%20source/movie_remote_data_source.dart';
import 'package:movies_app_clean_architecture/movies/data/repository/movie_repository.dart';
import 'package:movies_app_clean_architecture/movies/domain/repository/base_movies_repository.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_details_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_recommendation_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_now_playing_movies_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_popular_movies_usecase.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_top_rated_movies_usecase.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/mov_details/bloc/movie_details_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/movie_recommendation/bloc/recommendation_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/popular/bloc/popular_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/top_rated/bloc/top_rated_bloc.dart';

final sl = GetIt.instance;

init() {
  // UseCases
  sl.registerLazySingleton<GetMovieRecommendationsUseCase>(
    () => GetMovieRecommendationsUseCase(sl()),
  );
  sl.registerLazySingleton<GetMovieDetailsUseCase>(
    () => GetMovieDetailsUseCase(sl()),
  );
  sl.registerLazySingleton<GetTopRatedMoviesUsecase>(
    () => GetTopRatedMoviesUsecase(sl()),
  );
  sl.registerLazySingleton<GetPopularMoviesUseCase>(
    () => GetPopularMoviesUseCase(sl()),
  );
  sl.registerLazySingleton<GetNowPlayingMoviesUseCase>(
    () => GetNowPlayingMoviesUseCase(sl()),
  );

  // Blocs
  sl.registerFactory<RecommendationBloc>(() => RecommendationBloc(sl()));
  sl.registerFactory<MovieDetailsBloc>(() => MovieDetailsBloc(sl()));
  sl.registerFactory<TopRatedBloc>(() => TopRatedBloc(sl()));
  sl.registerFactory<PopularBloc>(() => PopularBloc(sl()));
  sl.registerFactory<MovieBloc>(() => MovieBloc(sl()));

  // Data Sources
  sl.registerLazySingleton<BaseMovieRemoteDataSource>(
    () => MovieRemoteDataSource(),
  );
  sl.registerLazySingleton<BaseMovieLocalDataSource>(
    () => MovieLocalDataSource(),
  );

  // Repository — now receives both remote + local
  sl.registerLazySingleton<BaseMoviesRepository>(
    () => MovieRepository(sl(), sl()),
  );
}
