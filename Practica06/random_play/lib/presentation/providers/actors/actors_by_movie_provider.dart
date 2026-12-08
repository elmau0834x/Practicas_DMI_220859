import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:random_play/domain/entities/actor.dart';
import 'package:random_play/presentation/providers/actors/actors_repository_provider.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

final actorsByMovieProvider =
    StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((ref) {
  final settings = ref.watch(settingsProvider);
  final actorsRepository = ref.watch(actorsRepositoryProvider);
  return ActorsByMovieNotifier(
    getActors: (movieId) => actorsRepository.getActorsByMovie(
      movieId,
      language: settings.language.apiCode,
      isTv: settings.isTv,
    ),
  );
});

typedef GetActorsCallback = Future<List<Actor>> Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String, List<Actor>>> {
  final GetActorsCallback getActors;

  ActorsByMovieNotifier({required this.getActors}) : super({});

  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;
    final List<Actor> actors = await getActors(movieId);
    if (!mounted) return;
    state = {...state, movieId: actors};
  }
}