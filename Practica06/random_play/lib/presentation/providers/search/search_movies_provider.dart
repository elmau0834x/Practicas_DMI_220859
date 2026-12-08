import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:random_play/domain/entities/movie.dart';
import 'package:random_play/presentation/providers/movies/movies_repository_provider.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchedMoviesProvider =
    StateNotifierProvider<SearchedMoviesNotifier, List<Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final movieRepository = ref.watch(movieRepositoryProvider);

  return SearchedMoviesNotifier(
    searchMovies: (query) => movieRepository.searchMovies(
      query,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
    ref: ref,
  );
});

typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

class SearchedMoviesNotifier extends StateNotifier<List<Movie>> {
  final SearchMoviesCallback searchMovies;
  final Ref ref;

  SearchedMoviesNotifier({
    required this.searchMovies,
    required this.ref,
  }) : super([]);

  Future<List<Movie>> searchMoviesByQuery(String query) async {
    final List<Movie> movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).update((state) => query);
    if (!mounted) return movies;
    state = movies;
    return movies;
  }
}