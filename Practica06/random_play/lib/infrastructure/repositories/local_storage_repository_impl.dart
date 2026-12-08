import 'package:random_play/domain/datasources/local_storage_datasource.dart';
import 'package:random_play/domain/entities/movie.dart';
import 'package:random_play/domain/repositories/local_storage_repository.dart';

class LocalStorageRepositoryImpl extends LocalStorageRepository {
  final LocalStorageDatasource datasource;
  LocalStorageRepositoryImpl(this.datasource);

  @override
  Future<bool> isMovieFavorite(int movieId, {bool isTv = false}) {
    return datasource.isMovieFavorite(movieId, isTv: isTv);
  }

  @override
  Future<List<Movie>> loadMovies({
    int limit = 10,
    int offset = 0,
    bool isTv = false,
  }) {
    return datasource.loadMovies(
      limit: limit,
      offset: offset,
      isTv: isTv,
    );
  }

  @override
  Future<void> toggleFavorite(Movie movie) {
    return datasource.toggleFavorite(movie);
  }
}