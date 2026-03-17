import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_top_rated_movies_usecase.dart';

part 'top_rated_event.dart';
part 'top_rated_state.dart';

class TopRatedBloc extends Bloc<TopRatedEvent, TopRatedState> {
  final GetTopRatedMoviesUsecase getTopRatedMoviesUseCase;

  TopRatedBloc(this.getTopRatedMoviesUseCase)
    : super(TopRatedMoviesInitialState()) {
    on<GetTopRatedMoviesEvent>((event, emit) async {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(TopRatedMoviesErrorState('No internet connection.'));
        return;
      }
      emit(TopRatedMoviesLoadingState());

      final result = await getTopRatedMoviesUseCase(NoParams());

      result.fold(
        (failure) => emit(TopRatedMoviesErrorState(failure.message)),
        (movies) => emit(TopRatedMoviesLoadedState(movies)),
      );
    });
  }
}
