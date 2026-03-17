import 'package:dartz/dartz.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/core/error/failure.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie.dart';
import 'package:movies_app_clean_architecture/movies/domain/repository/base_movies_repository.dart';

class GetTopRatedMoviesUsecase extends BaseUseCase<List<Movie>, NoParams> {
  final BaseMoviesRepository baseMoviesRepository;

  GetTopRatedMoviesUsecase(this.baseMoviesRepository);
  @override
  Future<Either<Failure, List<Movie>>> call(NoParams params) async {
    return await baseMoviesRepository.getTopRatedMovies();
  }
}
