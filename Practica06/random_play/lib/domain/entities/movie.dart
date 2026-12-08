import 'package:isar_community/isar.dart';

part 'movie.g.dart';


@collection
class Movie {

  Id? isarId;

  final bool adult;
  final String backdropPath;
  final List<String> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;
  final bool isTv;

  Movie({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
    this.isTv = false,
  });

  Movie copyWith({
    String? title,
    String? overview,
    bool? isTv,
  }) {
    return Movie(
      adult: adult,
      backdropPath: backdropPath,
      genreIds: genreIds,
      id: id,
      originalLanguage: originalLanguage,
      originalTitle: originalTitle,
      overview: overview ?? this.overview,
      popularity: popularity,
      posterPath: posterPath,
      releaseDate: releaseDate,
      title: title ?? this.title,
      video: video,
      voteAverage: voteAverage,
      voteCount: voteCount,
      isTv: isTv ?? this.isTv,
    )..isarId = isarId;
  }
}