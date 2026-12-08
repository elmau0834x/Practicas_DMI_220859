import 'package:random_play/domain/entities/actor.dart';

abstract class ActorsDatasource {
  Future<List<Actor>> getActorsByMovie(
    String movieId, {
    String language = 'es-MX',
    bool isTv = false,
  });
}
