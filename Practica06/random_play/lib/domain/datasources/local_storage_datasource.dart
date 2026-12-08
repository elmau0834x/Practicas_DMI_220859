import 'package:random_play/domain/entities/movie.dart';

abstract class LocalStorageDatasource {
  Future<void> toggleFavorite(Movie movie);
  Future<bool> isMovieFavorite(int movieId, {bool isTv = false});
  Future<List<Movie>> loadMovies({
    int limit = 10,
    int offset = 0,
    bool isTv = false,
  });
}
