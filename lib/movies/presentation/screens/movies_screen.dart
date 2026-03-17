import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_clean_architecture/core/services/services_locator.dart';
import 'package:movies_app_clean_architecture/movies/presentation/component/now_playing_component.dart';
import 'package:movies_app_clean_architecture/movies/presentation/component/popular_component.dart';
import 'package:movies_app_clean_architecture/movies/presentation/component/section_header_component.dart';
import 'package:movies_app_clean_architecture/movies/presentation/component/top_rated_component.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/now_playing/bloc/movies_event.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/popular/bloc/popular_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/top_rated/bloc/top_rated_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/screens/popular_movies_screen.dart';
import 'package:movies_app_clean_architecture/movies/presentation/screens/top_rated_movie_screen.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<MovieBloc>()..add(GetNowPlayingMoviesEvent()),
        ),
        BlocProvider(
          create: (context) => sl<PopularBloc>()..add(GetPopularMoviesEvent()),
        ),
        BlocProvider(
          create:
              (context) => sl<TopRatedBloc>()..add(GetTopRatedMoviesEvent()),
        ),
      ],
      child: _MoviesScreenBody(),
    );
  }
}

class _MoviesScreenBody extends StatelessWidget {
  const _MoviesScreenBody();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          key: const Key('movieScrollView'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NowPlayingComponent(),
              SectionHeader(
                title: 'Popular',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PopularMoviesScreen(),
                    ),
                  );
                },
              ),
              const PopularComponent(),
              SectionHeader(
                title: 'Top Rated',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TopRatedMovieScreen(),
                    ),
                  );
                },
              ),
              const TopRatedComponent(),
              const SizedBox(height: 50.0),
            ],
          ),
        ),
      ),
    );
  }
}
