import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:random_play/domain/entities/entities.dart';
import 'package:random_play/presentation/providers/providers.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';
import 'package:random_play/presentation/widgets/widgets.dart';

final similarMoviesProvider =
    FutureProvider.family<List<Movie>, int>((ref, int movieId) {
  final settings = ref.watch(settingsProvider);
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getSimilarMovies(
    movieId,
    language: settings.language.apiCode,
    isTv: settings.isTv,
  );
});

class SimilarMovies extends ConsumerWidget {
  final int movieId;

  const SimilarMovies({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final similarMoviesFuture = ref.watch(similarMoviesProvider(movieId));
    final strings = ref.watch(settingsProvider).strings;

    return similarMoviesFuture.when(
      data: (movies) => _Recomendations(movies: movies, title: strings.similar),
      error: (_, __) => const SizedBox.shrink(),
      loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
}

class _Recomendations extends StatelessWidget {
  final List<Movie> movies;
  final String title;

  const _Recomendations({required this.movies, required this.title});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsetsDirectional.only(bottom: 50),
      child: MovieHorizontalListview(
        title: title,
        movies: movies,
      ),
    );
  }
}