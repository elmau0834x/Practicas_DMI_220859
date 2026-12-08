import 'package:random_play/domain/datasources/movies_datasource.dart';
import 'package:random_play/domain/entities/entities.dart';
import 'package:random_play/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl extends MoviesRepository {
  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getNowPlaying({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getNowPlaying(
      page: page,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getPopular({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getPopular(
      page: page,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getTopRated({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getTopRated(
      page: page,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getUpcoming({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getUpcoming(
      page: page,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<Movie> getMovieById(
    String id, {
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getMovieById(
      id,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> searchMovies(
    String query, {
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.searchMovies(
      query,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getSimilarMovies(
    int movieId, {
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getSimilarMovies(
      movieId,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Video>> getYoutubeVideosById(
    int movieId, {
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getYoutubeVideosById(
      movieId,
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<String> getCertification(
    int movieId, {
    required String country,
    bool isTv = false,
  }) {
    return datasource.getCertification(
      movieId,
      country: country,
      isTv: isTv,
    );
  }
}