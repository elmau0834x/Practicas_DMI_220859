import 'package:random_play/domain/datasources/actors_datasource.dart';
import 'package:random_play/domain/entities/actor.dart';
import 'package:random_play/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {
  final ActorsDatasource datasource;
  ActorRepositoryImpl(this.datasource);

  @override
  Future<List<Actor>> getActorsByMovie(
    String movieId, {
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return datasource.getActorsByMovie(
      movieId,
      language: language,
      isTv: isTv,
    );
  }
}