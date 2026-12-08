enum ContentType { movies, tv }

class AppLanguage {
  final String code;
  final String apiCode;
  final String country;
  final String name;
  final String flag;

  const AppLanguage({
    required this.code,
    required this.apiCode,
    required this.country,
    required this.name,
    required this.flag,
  });
}

class AppLanguages {
  static const spanish = AppLanguage(
    code: 'es',
    apiCode: 'es-MX',
    country: 'MX',
    name: 'Español',
    flag: '🇲🇽',
  );

  static const english = AppLanguage(
    code: 'en',
    apiCode: 'en-US',
    country: 'US',
    name: 'English',
    flag: '🇺🇸',
  );

  static const german = AppLanguage(
    code: 'de',
    apiCode: 'de-DE',
    country: 'DE',
    name: 'Deutsch',
    flag: '🇩🇪',
  );

  static const japanese = AppLanguage(
    code: 'ja',
    apiCode: 'ja-JP',
    country: 'JP',
    name: '日本語',
    flag: '🇯🇵',
  );

  static const arabic = AppLanguage(
    code: 'ar',
    apiCode: 'ar-EG',
    country: 'EG',
    name: 'العربية',
    flag: '🇪🇬',
  );

  static const List<AppLanguage> all = [
    spanish,
    english,
    german,
    japanese,
    arabic,
  ];

  static AppLanguage fromApiCode(String apiCode) {
    return all.firstWhere(
      (lang) => lang.apiCode == apiCode,
      orElse: () => spanish,
    );
  }
}