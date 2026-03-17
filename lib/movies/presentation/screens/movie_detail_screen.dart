import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app_clean_architecture/core/services/services_locator.dart';
import 'package:movies_app_clean_architecture/core/utils/app_constants.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_details.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_genres.dart';
import 'package:movies_app_clean_architecture/movies/domain/entities/movie_recommendation.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/mov_details/bloc/movie_details_bloc.dart';
import 'package:movies_app_clean_architecture/movies/presentation/controller/movie_recommendation/bloc/recommendation_bloc.dart';

import 'package:shimmer/shimmer.dart';

class MovieDetailScreen extends StatelessWidget {
  final int id;

  const MovieDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => sl<MovieDetailsBloc>()..add(GetMovieDetails(id)),
          ),
          BlocProvider(
            create:
                (_) =>
                    sl<RecommendationBloc>()..add(GetMovieRecommendations(id)),
          ),
        ],
        child: MovieDetailContent(id),
      ),
    );
  }
}

class MovieDetailContent extends StatelessWidget {
  const MovieDetailContent(this.id, {super.key});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieDetailsBloc, MovieDetailsState>(
      builder: (context, detailsState) {
        switch (detailsState) {
          case MovieDetailsLoading():
            return const Center(child: CircularProgressIndicator());
          case MovieDetailsError():
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    detailsState.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MovieDetailsBloc>().add(GetMovieDetails(id));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          case MovieDetailsLoaded():
            final movie = detailsState.movieDetails;
            return BlocBuilder<RecommendationBloc, RecommendationState>(
              builder: (context, recState) {
                switch (recState) {
                  case RecommendationLoading():
                    return const Center(child: CircularProgressIndicator());
                  case RecommendationError():
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            recState.message,
                            style: const TextStyle(color: Colors.red),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              context.read<RecommendationBloc>().add(
                                GetMovieRecommendations(id),
                              );
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  case RecommendationLoaded():
                    final recommendations = recState.recommendations;
                    return _buildContent(context, movie, recommendations);
                  default:
                    return const SizedBox.shrink();
                }
              },
            );
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    MovieDetails movie,
    List<MovieRecommendation> recommendations,
  ) {
    return CustomScrollView(
      key: const Key('movieDetailScrollView'),
      slivers: [
        _buildAppBar(context, movie),
        _buildDetails(context, movie),
        _buildSectionTitle('More like this'),
        _buildRecommendations(recommendations),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context, MovieDetails movie) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 250.0,
      flexibleSpace: FlexibleSpaceBar(
        background: FadeIn(
          duration: const Duration(milliseconds: 500),
          child: ShaderMask(
            shaderCallback: (rect) {
              return const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black,
                  Colors.black,
                  Colors.transparent,
                ],
                stops: [0.0, 0.5, 1.0, 1.0],
              ).createShader(Rect.fromLTRB(0.0, 0.0, rect.width, rect.height));
            },
            blendMode: BlendMode.dstIn,
            child: CachedNetworkImage(
              width: MediaQuery.of(context).size.width,
              imageUrl: AppConstants.imageUrl(movie.backdropPath),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context, MovieDetails movie) {
    return SliverToBoxAdapter(
      child: FadeInUp(
        from: 20,
        duration: const Duration(milliseconds: 500),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                movie.title,
                style: GoogleFonts.poppins(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8.0),
              Row(
                children: [
                  _buildYear(movie.releaseDate),
                  const SizedBox(width: 16.0),
                  _buildRating(movie.voteAverage),
                  const SizedBox(width: 16.0),
                  Text(
                    _showDuration(movie.runtime),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 4,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),
              Text(
                movie.overview,
                style: const TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Genres: ${_showGenres(movie.genres)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12.0,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildYear(String releaseDate) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 8.0),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Text(
        releaseDate.split('-')[0],
        style: const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w500,
          color: Colors.white70,
        ),
      ),
    );
  }

  Widget _buildRating(double voteAverage) {
    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 20.0),
        const SizedBox(width: 4.0),
        Text(
          voteAverage.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
      sliver: SliverToBoxAdapter(
        child: FadeInUp(
          from: 20,
          duration: const Duration(milliseconds: 500),
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendations(List<MovieRecommendation> recommendations) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 24.0),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          final recommendation = recommendations[index];
          return FadeInUp(
            from: 20,
            duration: const Duration(milliseconds: 500),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(4.0)),
              child: InkWell(
                onTap:
                    () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                MovieDetailScreen(id: recommendation.id),
                      ),
                    ),
                child: CachedNetworkImage(
                  imageUrl: AppConstants.imageUrl(recommendation.backdropPath),
                  placeholder:
                      (context, url) => Shimmer.fromColors(
                        baseColor: Colors.grey[850]!,
                        highlightColor: Colors.grey[800]!,
                        child: Container(
                          height: 170.0,
                          width: 120.0,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                  height: 180.0,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        }, childCount: recommendations.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 8.0,
          crossAxisSpacing: 8.0,
          childAspectRatio: 3 / 5,
          crossAxisCount: 3,
        ),
      ),
    );
  }

  String _showGenres(List<MovieGenres> genres) =>
      genres.map((g) => g.name).join(', ');

  String _showDuration(int runtime) {
    final hours = (runtime / 60).toString().split('.')[0];
    final minutes = (runtime % 60).toString().split('.').last;
    return hours.isEmpty ? '${minutes}m' : '${hours}h ${minutes}m';
  }
}
