import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_recommendation.dart';
import 'package:movies_app_clean_architecture/movies/domain/usecase/get_movie_recommendation_usecase.dart';

part 'recommendation_event.dart';
part 'recommendation_state.dart';

class RecommendationBloc
    extends Bloc<RecommendationEvent, RecommendationState> {
  final GetMovieRecommendationsUseCase getMovieRecommendationsUseCase;
  RecommendationBloc(this.getMovieRecommendationsUseCase)
    : super(RecommendationInitial()) {
    on<GetMovieRecommendations>((event, emit) async {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(RecommendationError('No internet connection.'));
        return;
      }
      emit(RecommendationLoading());
      final result = await getMovieRecommendationsUseCase(
        MovieRecommendationParams(event.id),
      );
      result.fold(
        (failure) => emit(RecommendationError(failure.message)),
        (recommendations) => emit(RecommendationLoaded(recommendations)),
      );
    });
  }
}
