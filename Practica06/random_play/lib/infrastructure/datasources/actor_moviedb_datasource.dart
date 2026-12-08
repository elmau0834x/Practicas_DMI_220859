import 'package:dio/dio.dart';
import 'package:random_play/config/constants/environment.dart';
import 'package:random_play/domain/datasources/actors_datasource.dart';
import 'package:random_play/domain/entities/actor.dart';
import 'package:random_play/infrastructure/mappers/actor_mapper.dart';
import 'package:random_play/infrastructure/models/moviedb/credits_response.dart';

class ActorMovieDbDatasource extends ActorsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
      },
    ),
  );

  @override
  Future<List<Actor>> getActorsByMovie(
    String movieId, {
    String language = 'es-MX',
    bool isTv = false,
  }) async {
    final path = isTv ? '/tv/$movieId/credits' : '/movie/$movieId/credits';
    final response = await dio.get(path, queryParameters: {'language': language});
    final castResponse = CreditsResponse.fromJson(response.data);

    return castResponse.cast
        .map((cast) => ActorMapper.castToEntity(cast))
        .toList();
  }
}