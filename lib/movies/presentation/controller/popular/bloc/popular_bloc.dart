import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/core/base_usecase/base_use_case.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_popular_movies_usecase.dart';

part 'popular_event.dart';
part 'popular_state.dart';

class PopularBloc extends Bloc<PopularEvent, PopularState> {
  final GetPopularMoviesUseCase getPopularMoviesUseCase;

  PopularBloc(this.getPopularMoviesUseCase)
    : super(PopularMoviesInitialState()) {
    on<GetPopularMoviesEvent>((event, emit) async {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(PopularMoviesErrorState('No internet connection.'));
        return;
      }
      emit(PopularMoviesLoadingState());

      final result = await getPopularMoviesUseCase(NoParams());
      result.fold((failure) => emit(PopularMoviesErrorState(failure.message)), (
        movies,
      ) {
        return emit(PopularMoviesLoadedState(movies));
      });
    });
  }
}
