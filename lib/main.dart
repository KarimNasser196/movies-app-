import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movies_app_clean_architecture/core/services/services_locator.dart';
import 'package:movies_app_clean_architecture/core/utils/hive_constants.dart';
import 'package:movies_app_clean_architecture/movies/data/model/genres_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_details_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_model.dart';
import 'package:movies_app_clean_architecture/movies/data/model/movie_recommendation_model.dart';
import 'package:movies_app_clean_architecture/movies/presentation/screens/movies_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  // Register TypeAdapters
  Hive.registerAdapter(MovieModelAdapter());
  Hive.registerAdapter(MovieDetailsModelAdapter());
  Hive.registerAdapter(MovieRecommendationModelAdapter());
  Hive.registerAdapter(GenresModelAdapter());
  // Open all boxes before the app starts
  await Future.wait([
    Hive.openBox<MovieModel>(HiveConstants.nowPlayingBox),
    Hive.openBox<MovieModel>(HiveConstants.popularMoviesBox),
    Hive.openBox<MovieModel>(HiveConstants.topRatedMoviesBox),
    Hive.openBox<MovieDetailsModel>(HiveConstants.movieDetailsBox),
    Hive.openBox<MovieRecommendationModel>(
      HiveConstants.movieRecommendationsBox,
    ),
    Hive.openBox<int>(HiveConstants.cacheTimestampBox),
  ]);
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies App',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,

      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        ),
        textTheme: GoogleFonts.poppinsTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.redAccent,
          brightness: Brightness.dark,
        ),
      ),
      home: MoviesScreen(),
    );
  }
}
