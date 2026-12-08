import 'package:dio/dio.dart';
import 'package:random_play/config/constants/environment.dart';
import 'package:random_play/config/helpers/age_rating.dart';
import 'package:random_play/domain/datasources/movies_datasource.dart';
import 'package:random_play/domain/entities/movie.dart';
import 'package:random_play/domain/entities/video.dart';
import 'package:random_play/infrastructure/mappers/movie_mapper.dart';
import 'package:random_play/infrastructure/mappers/video_mapper.dart';
import 'package:random_play/infrastructure/models/moviedb/movie_details.dart';
import 'package:random_play/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:random_play/infrastructure/models/moviedb/moviedb_videos.dart';

class MoviedbDatasource extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {'api_key': Environment.theMovieDbKey},
    ),
  );

  Map<String, dynamic> _normalizeItemJson(Map<String, dynamic> raw) {
    final map = Map<String, dynamic>.from(raw);
    map['adult'] = map['adult'] ?? false;
    map['backdrop_path'] = map['backdrop_path'] ?? '';
    map['genre_ids'] = map['genre_ids'] ?? <int>[];
    map['original_language'] = map['original_language'] ?? '';
    map['popularity'] = map['popularity'] ?? 0.0;
    map['poster_path'] = map['poster_path'] ?? '';
    map['vote_average'] = map['vote_average'] ?? 0.0;
    map['vote_count'] = map['vote_count'] ?? 0;
    map['homepage'] = map['homepage'] ?? '';
    map['tagline'] = map['tagline'] ?? '';
    map['status'] = map['status'] ?? '';
    map['title'] = map['title'] ?? map['name'] ?? '';
    map['original_title'] = map['original_title'] ?? map['original_name'] ?? '';
    final rawDate = (map['release_date'] ?? map['first_air_date'] ?? '')
        .toString();
    map['release_date'] = rawDate.isNotEmpty ? rawDate : '1900-01-01';

    // Campos que /tv/{id} devuelve en null pero MovieDetails espera no nulos
    map['budget'] = map['budget'] ?? 0;
    map['imdb_id'] = map['imdb_id'] ?? '';
    map['revenue'] = map['revenue'] ?? 0;
    map['runtime'] =
        map['runtime'] ??
        ((map['episode_run_time'] as List?)?.isNotEmpty == true
            ? map['episode_run_time'][0]
            : 0);
    map['video'] = map['video'] ?? false;

    return map;
  }

  List<Movie> _jsonToMovies(Map<String, dynamic> json, {required bool isTv}) {
    final normalizedJson = Map<String, dynamic>.from(json);
    final rawResults = (json['results'] as List<dynamic>? ?? []);
    normalizedJson['results'] = rawResults
        .map((item) => _normalizeItemJson(item as Map<String, dynamic>))
        .toList();

    final movieDBResponse = MovieDbResponse.fromJson(normalizedJson);

    return movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map(
          (moviedb) =>
              MovieMapper.movieDBToEntity(moviedb).copyWith(isTv: isTv),
        )
        .toList();
  }

  Future<List<Movie>> _fetchListWithFallback({
    required String path,
    required Map<String, dynamic> queryParams,
    required String language,
    required bool isTv,
  }) async {
    final response = await dio.get(
      path,
      queryParameters: {...queryParams, 'language': language},
    );
    final items = _jsonToMovies(response.data, isTv: isTv);

    // Respaldo en inglés si algún título llegó sin sinopsis
    if (language != 'en-US' && items.any((m) => m.overview.trim().isEmpty)) {
      final enResponse = await dio.get(
        path,
        queryParameters: {...queryParams, 'language': 'en-US'},
      );
      final enItems = _jsonToMovies(enResponse.data, isTv: isTv);
      final enMap = {for (final m in enItems) m.id: m};

      return items.map((m) {
        if (m.overview.trim().isNotEmpty) return m;
        final fallback = enMap[m.id];
        if (fallback == null) return m;
        return m.copyWith(
          overview: fallback.overview,
          title: m.title.trim().isEmpty ? fallback.title : m.title,
        );
      }).toList();
    }

    return items;
  }

  @override
  Future<List<Movie>> getNowPlaying({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return _fetchListWithFallback(
      path: isTv ? '/tv/on_the_air' : '/movie/now_playing',
      queryParams: {'page': page},
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getPopular({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return _fetchListWithFallback(
      path: isTv ? '/tv/popular' : '/movie/popular',
      queryParams: {'page': page},
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getTopRated({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return _fetchListWithFallback(
      path: isTv ? '/tv/top_rated' : '/movie/top_rated',
      queryParams: {'page': page},
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getUpcoming({
    int page = 1,
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return _fetchListWithFallback(
      path: isTv ? '/tv/airing_today' : '/movie/upcoming',
      queryParams: {'page': page},
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<Movie> getMovieById(
    String id, {
    String language = 'es-MX',
    bool isTv = false,
  }) async {
    final path = isTv ? '/tv/$id' : '/movie/$id';
    final response = await dio.get(
      path,
      queryParameters: {'language': language},
    );
    if (response.statusCode != 200) {
      throw Exception('Content with id: $id not found');
    }

    final normalized = _normalizeItemJson(
      response.data as Map<String, dynamic>,
    );
    final movieDetails = MovieDetails.fromJson(normalized);
    var entity = MovieMapper.movieDetailsToEntity(movieDetails)
        .copyWith(isTv: isTv);

    // Respaldo en inglés para detalle sin sinopsis
    if (language != 'en-US' && entity.overview.trim().isEmpty) {
      final enResponse = await dio.get(
        path,
        queryParameters: {'language': 'en-US'},
      );
      if (enResponse.statusCode == 200) {
        final enNorm = _normalizeItemJson(
          enResponse.data as Map<String, dynamic>,
        );
        final enDetails = MovieDetails.fromJson(enNorm);
        final enEntity = MovieMapper.movieDetailsToEntity(enDetails);
        entity = entity.copyWith(
          overview: enEntity.overview,
          title: entity.title.trim().isEmpty ? enEntity.title : entity.title,
        );
      }
    }

    return entity;
  }

  @override
  Future<List<Movie>> searchMovies(
    String query, {
    String language = 'es-MX',
    bool isTv = false,
  }) async {
    if (query.isEmpty) return [];
    return _fetchListWithFallback(
      path: isTv ? '/search/tv' : '/search/movie',
      queryParams: {'query': query},
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Movie>> getSimilarMovies(
    int movieId, {
    String language = 'es-MX',
    bool isTv = false,
  }) {
    return _fetchListWithFallback(
      path: isTv ? '/tv/$movieId/similar' : '/movie/$movieId/similar',
      queryParams: {},
      language: language,
      isTv: isTv,
    );
  }

  @override
  Future<List<Video>> getYoutubeVideosById(
    int movieId, {
    String language = 'es-MX',
    bool isTv = false,
  }) async {
    final path = isTv ? '/tv/$movieId/videos' : '/movie/$movieId/videos';
    final response = await dio.get(
      path,
      queryParameters: {'language': language},
    );
    var moviedbVideosResponse = MoviedbVideosResponse.fromJson(response.data);

    // Si no hay tráilers en el idioma elegido, buscar en inglés
    if (moviedbVideosResponse.results.isEmpty && language != 'en-US') {
      final enResponse = await dio.get(
        path,
        queryParameters: {'language': 'en-US'},
      );
      moviedbVideosResponse = MoviedbVideosResponse.fromJson(enResponse.data);
    }

    
    final videos = <Video>[];
    for (final moviedbVideo in moviedbVideosResponse.results) {
      if (moviedbVideo.site == 'YouTube') {
        videos.add(VideoMapper.moviedbVideoToEntity(moviedbVideo));
      }
    }
    final trailers = videos.where((v) => v.name.toLowerCase().contains('trailer')).toList();
    return trailers.isNotEmpty ? [...trailers, ...videos.where((v) => !trailers.contains(v))] : videos;
  }

  @override
  Future<String> getCertification(
    int movieId, {
    required String country,
    bool isTv = false,
  }) async {
    try {
      if (isTv) {
        final response = await dio.get('/tv/$movieId/content_ratings');
        final results = (response.data['results'] as List<dynamic>? ?? []);

        String findRating(String code) {
          for (final item in results) {
            if ((item['iso_3166_1'] ?? '').toString().toUpperCase() == code) {
              final r = (item['rating'] ?? '').toString().trim();
              if (r.isNotEmpty) return r;
            }
          }
          return '';
        }

        final direct = findRating(country.toUpperCase());
        if (direct.isNotEmpty) {
          return AgeRatings.format(
            country: country,
            rawRating: direct,
            isTv: true,
          );
        }
        if (country.toUpperCase() == 'EG') {
          final us = findRating('US');
          return AgeRatings.mapUsToEgypt(us, isTv: true);
        }
        return 'NR';
      } else {
        final response = await dio.get('/movie/$movieId/release_dates');
        final results = (response.data['results'] as List<dynamic>? ?? []);

        String findMovieCert(String code) {
          for (final item in results) {
            if ((item['iso_3166_1'] ?? '').toString().toUpperCase() == code) {
              final releases = (item['release_dates'] as List<dynamic>? ?? []);
              // Preferir estreno en cines (type == 3)
              for (final rel in releases) {
                if (rel['type'] == 3 &&
                    (rel['certification'] ?? '').toString().trim().isNotEmpty) {
                  return rel['certification'].toString().trim();
                }
              }
              for (final rel in releases) {
                if ((rel['certification'] ?? '').toString().trim().isNotEmpty) {
                  return rel['certification'].toString().trim();
                }
              }
            }
          }
          return '';
        }

        final direct = findMovieCert(country.toUpperCase());
        if (direct.isNotEmpty) {
          return AgeRatings.format(
            country: country,
            rawRating: direct,
            isTv: false,
          );
        }
        if (country.toUpperCase() == 'EG') {
          final us = findMovieCert('US');
          return AgeRatings.mapUsToEgypt(us, isTv: false);
        }
        return 'NR';
      }
    } catch (_) {
      return 'NR';
    }
  }
}
