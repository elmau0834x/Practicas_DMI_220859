import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:random_play/domain/entities/movie.dart';
import 'package:random_play/domain/repositories/local_storage_repository.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';
import 'package:random_play/presentation/providers/storage/local_storage_provider.dart';

final favoriteMoviesProvider =
    StateNotifierProvider<StorageMoviesNotifier, Map<int, Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);
  return StorageMoviesNotifier(
    localStorageRepository: localStorageRepository,
    isTv: settings.isTv,
  )..loadNextPage();
});

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final LocalStorageRepository localStorageRepository;
  final bool isTv;

  StorageMoviesNotifier({
    required this.localStorageRepository,
    required this.isTv,
  }) : super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadMovies(
      offset: page * 10,
      limit: 20,
      isTv: isTv,
    );
    page++;

    final tempMoviesMap = <int, Movie>{};
    for (final movie in movies) {
      tempMoviesMap[movie.id] = movie;
    }

    if (!mounted) return movies;
    state = {...state, ...tempMoviesMap};
    return movies;
  }

  Future<void> toggleFavorite(Movie movie) async {
    await localStorageRepository.toggleFavorite(movie);
    final bool isMovieInFavorites = state[movie.id] != null;

    if (isMovieInFavorites) {
      state.remove(movie.id);
      state = {...state};
    } else {
      state = {...state, movie.id: movie};
    }
  }
}