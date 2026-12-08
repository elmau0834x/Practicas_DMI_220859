import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:random_play/domain/datasources/local_storage_datasource.dart';
import 'package:random_play/domain/entities/movie.dart';

class IsarDatasource extends LocalStorageDatasource {
  late Future<Isar> db;

  IsarDatasource() {
    db = openDB();
  }

  Future<Isar> openDB() async {
    final dir = await getApplicationDocumentsDirectory();
    if (Isar.instanceNames.isEmpty) {
      return await Isar.open(
        [MovieSchema],
        inspector: true,
        directory: dir.path,
      );
    }
    return Future.value(Isar.getInstance());
  }

  @override
  Future<bool> isMovieFavorite(int movieId, {bool isTv = false}) async {
    final isar = await db;
    final Movie? isFavoriteMovie = await isar.movies
        .filter()
        .idEqualTo(movieId)
        .isTvEqualTo(isTv)
        .findFirst();
    return isFavoriteMovie != null;
  }

  @override
  Future<void> toggleFavorite(Movie movie) async {
    final isar = await db;
    final favoriteMovie = await isar.movies
        .filter()
        .idEqualTo(movie.id)
        .isTvEqualTo(movie.isTv)
        .findFirst();

    if (favoriteMovie != null) {
      isar.writeTxnSync(() => isar.movies.deleteSync(favoriteMovie.isarId!));
      return;
    }

    isar.writeTxnSync(() => isar.movies.putSync(movie));
  }

  @override
  Future<List<Movie>> loadMovies({
    int limit = 10,
    int offset = 0,
    bool isTv = false,
  }) async {
    final isar = await db;
    return isar.movies
        .filter()
        .isTvEqualTo(isTv)
        .offset(offset)
        .limit(limit)
        .findAll();
  }
}