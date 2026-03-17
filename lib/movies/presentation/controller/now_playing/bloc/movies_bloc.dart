import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_now_playing_movies_usecase.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_event.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_state.dart';

class MovieBloc extends Bloc<MoviesEvent, MoviesState> {
  final GetNowPlayingMoviesUseCase getNowPlayingMoviesUseCase;

  MovieBloc(this.getNowPlayingMoviesUseCase) : super(MoviesInitialState()) {
    on<GetNowPlayingMoviesEvent>((event, emit) async {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(MoviesErrorState('No internet connection.'));
        return;
      }
      emit(MoviesLoadingState());
      final result = await getNowPlayingMoviesUseCase(NoParams());
      result.fold(
        (l) {
          emit(MoviesErrorState(l.message));
        },
        (r) {
          emit(MoviesLoadedState(r));
        },
      );
    });
  }
}
