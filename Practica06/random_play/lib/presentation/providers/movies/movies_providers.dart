import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:random_play/domain/entities/movie.dart';
import 'package:random_play/presentation/providers/movies/movies_repository_provider.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

final nowPlayingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final repo = ref.watch(movieRepositoryProvider);
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) => repo.getNowPlaying(
      page: page,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
  )..loadNextPage();
});

final popularMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final repo = ref.watch(movieRepositoryProvider);
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) => repo.getPopular(
      page: page,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
  )..loadNextPage();
});

final upcomingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final repo = ref.watch(movieRepositoryProvider);
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) => repo.getUpcoming(
      page: page,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
  )..loadNextPage();
});

final topRatedMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final repo = ref.watch(movieRepositoryProvider);
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) => repo.getTopRated(
      page: page,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
  )..loadNextPage();
});

typedef MovieCallback = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {
  int currentPage = 0;
  bool isLoading = false;
  MovieCallback fetchMoreMovies;

  MoviesNotifier({
    required this.fetchMoreMovies,
  }) : super([]);

  Future<void> loadNextPage() async {
    if (isLoading) return;
    isLoading = true;
    currentPage++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);
    if (!mounted) return;
    state = [...state, ...movies];
    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false;
  }
}