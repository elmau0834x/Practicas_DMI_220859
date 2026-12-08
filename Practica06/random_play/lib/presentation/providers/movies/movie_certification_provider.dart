import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:random_play/presentation/providers/movies/movies_repository_provider.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';

final movieCertificationProvider =
    FutureProvider.family<String, int>((ref, movieId) async {
  final settings = ref.watch(settingsProvider);
  final repo = ref.watch(movieRepositoryProvider);
  return repo.getCertification(
    movieId,
    country: settings.language.country,
    isTv: settings.isTv,
  );
});