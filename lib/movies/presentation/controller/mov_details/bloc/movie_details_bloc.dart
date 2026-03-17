import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_details.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_details_usecase.dart';
part 'movie_details_event.dart';
part 'movie_details_state.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  GetMovieDetailsUseCase getMovieDetailsUseCase;
  MovieDetailsBloc(this.getMovieDetailsUseCase) : super(MovieDetailsInitial()) {
    on<GetMovieDetails>((event, emit) async {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(MovieDetailsError('No internet connection.'));
        return;
      }
      emit(MovieDetailsLoading());
      final result = await getMovieDetailsUseCase(MovieDetailsParams(event.id));
      result.fold(
        (l) {
          emit(MovieDetailsError(l.message));
        },
        (r) {
          emit(MovieDetailsLoaded(r));
        },
      );
    });
  }
}
