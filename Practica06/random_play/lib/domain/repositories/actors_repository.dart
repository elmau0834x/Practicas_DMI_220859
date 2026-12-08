import 'package:random_play/domain/entities/actor.dart';


abstract class ActorsRepository {

  Future<List<Actor>> getActorsByMovie(
    String movieId, {
    String language = 'es-MX',
    bool isTv = false,
  });

}