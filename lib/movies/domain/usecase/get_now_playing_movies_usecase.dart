import 'package:dartz/dartz.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/core/error/failure.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie.dart';
import 'package:movies_app_clean_architecture/movies/domain/repository/base_movies_repository.dart';

class GetNowPlayingMoviesUseCase extends BaseUseCase<List<Movie>, NoParams> {
  final BaseMoviesRepository repository;

  GetNowPlayingMoviesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Movie>>> call(NoParams params) async {
    return await repository.getNowPlayingMovies();
  }
}
