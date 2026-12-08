import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:random_play/domain/entities/movie.dart';
import 'package:random_play/presentation/providers/movies/movies_repository_provider.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

final movieInfoProvider =
    StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref) {
  final settings = ref.watch(settingsProvider);
  final movieRepository = ref.watch(movieRepositoryProvider);
  return MovieMapNotifier(
    getMovie: (movieId) => movieRepository.getMovieById(
      movieId,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
  );
});

typedef GetMovieCallback = Future<Movie> Function(String movieId);

class MovieMapNotifier extends StateNotifier<Map<String, Movie>> {
  final GetMovieCallback getMovie;

  MovieMapNotifier({required this.getMovie}) : super({});

  Future<void> loadMovie(String movieId) async {
    if (state[movieId] != null) return;
    final movie = await getMovie(movieId);
    if (!mounted) return;
    state = {...state, movieId: movie};
  }
}