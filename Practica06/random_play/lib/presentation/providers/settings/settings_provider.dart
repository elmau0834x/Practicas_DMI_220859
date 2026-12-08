import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:random_play/config/i18n/app_language.dart';
import 'package:random_play/config/i18n/app_strings.dart';

class SettingsState {
  final AppLanguage language;
  final ContentType contentType;

  const SettingsState({
    this.language = AppLanguages.spanish,
    this.contentType = ContentType.movies,
  });

  bool get isTv => contentType == ContentType.tv;
  AppStrings get strings => AppStrings(language.code);

  SettingsState copyWith({
    AppLanguage? language,
    ContentType? contentType,
  }) {
    return SettingsState(
      language: language ?? this.language,
      contentType: contentType ?? this.contentType,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  static const _langKey = 'selected_language_api';
  static const _contentKey = 'selected_content_type';

  SettingsNotifier({
    AppLanguage initialLanguage = AppLanguages.spanish,
    ContentType initialContent = ContentType.movies,
  }) : super(
          SettingsState(
            language: initialLanguage,
            contentType: initialContent,
          ),
        );

  Future<void> setLanguage(AppLanguage newLanguage) async {
    if (state.language.apiCode == newLanguage.apiCode) return;
    state = state.copyWith(language: newLanguage);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, newLanguage.apiCode);
  }

  Future<void> setContentType(ContentType newType) async {
    if (state.contentType == newType) return;
    state = state.copyWith(contentType: newType);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_contentKey, newType.name);
  }

  static Future<SettingsNotifier> createFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString(_langKey);
    final savedContent = prefs.getString(_contentKey);

    return SettingsNotifier(
      initialLanguage: savedLang != null
          ? AppLanguages.fromApiCode(savedLang)
          : AppLanguages.spanish,
      initialContent: savedContent == ContentType.tv.name
          ? ContentType.tv
          : ContentType.movies,
    );
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  throw UnimplementedError('Inicializar en main.dart mediante overrides');
});