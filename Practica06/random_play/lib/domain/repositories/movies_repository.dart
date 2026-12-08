import 'package:random_play/domain/entities/entities.dart';


abstract class MoviesRepository {

Future<List<Movie>> getNowPlaying({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<List<Movie>> getPopular({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<List<Movie>> getUpcoming({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<List<Movie>> getTopRated({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<Movie> getMovieById(
    String id, {
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<List<Movie>> searchMovies(
    String query, {
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<List<Movie>> getSimilarMovies(
    int movieId, {
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<List<Video>> getYoutubeVideosById(
    int movieId, {
    String language = 'es-MX',
    bool isTv = false,
  });

  Future<String> getCertification(
    int movieId, {
    required String country,
    bool isTv = false,
  });
}