import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/core/utils/app_constants.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_event.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_state.dart';
import 'package:movies_app_clean_architecture/movies/presentation/screens/movie_detail_screen.dart';

class NowPlayingComponent extends StatelessWidget {
  const NowPlayingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieBloc, MoviesState>(
      builder: (context, state) {
        return switch (state) {
          MoviesInitialState() => const SizedBox(),
          MoviesLoadingState() => SizedBox(
            height: 400.0,
            width: double.infinity,
            child: const Center(child: CircularProgressIndicator()),
          ),
          MoviesLoadedState() => FadeIn(
            duration: const Duration(milliseconds: 500),
            child: CarouselSlider(
              options: CarouselOptions(
                height: 400.0,
                viewportFraction: 1.0,
                onPageChanged: (index, reason) {},
              ),
              items:
                  state.movies.map((item) {
                    return GestureDetector(
                      key: const Key('openMovieMinimalDetail'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => MovieDetailScreen(id: item.id),
                          ),
                        );
                      },
                      child: Stack(
                        children: [
                          CachedNetworkImage(
                            height: 560.0,
                            imageUrl: AppConstants.imageUrl(item.backdropPath),
                            fit: BoxFit.cover,
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.circle,
                                        color: Colors.redAccent,
                                        size: 16.0,
                                      ),
                                      const SizedBox(width: 4.0),
                                      Text(
                                        'Now Playing'.toUpperCase(),
                                        style: const TextStyle(fontSize: 16.0),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Text(
                                    item.title,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
            ),
          ),

          MoviesErrorState() => SizedBox(
            height: 400,
            width: double.infinity,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MovieBloc>().add(GetNowPlayingMoviesEvent());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        };
      },
    );
  }
}
