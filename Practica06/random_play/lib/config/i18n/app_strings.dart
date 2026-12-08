class AppStrings {
  final String code;

  const AppStrings(this.code);

  static const Map<String, Map<String, String>> _values = {
    'es': {
      'appName': 'Random Play',
      'ageRating': 'Clasificación',
      'home': 'Inicio',
      'popular': 'Populares',
      'favorites': 'Favoritos',
      'inTheaters': 'En cines',
      'upcoming': 'Próximamente',
      'topRated': 'Mejor calificadas',
      'onTheAir': 'En emisión',
      'airingToday': 'Se emiten hoy',
      'settings': 'Configuración',
      'content': 'Contenido',
      'movies': 'Películas',
      'series': 'Series',
      'language': 'Idioma',
      'synopsis': 'Sinopsis',
      'noSynopsis': 'Sin sinopsis disponible.',
      'cast': 'Reparto',
      'trailer': 'Tráiler',
      'similar': 'Similares',
      'releaseDate': 'Estreno',
      'searchMovies': 'Buscar película',
      'searchSeries': 'Buscar serie',
      'noFavorites': 'No tienes favoritos aún',
      'goSearch': 'Buscar títulos',
      'loading': 'Cargando catálogo...',
    },
    'en': {
      'appName': 'Random Play',
      'ageRating': 'Age rating',
      'home': 'Home',
      'popular': 'Popular',
      'favorites': 'Favorites',
      'inTheaters': 'In theaters',
      'upcoming': 'Upcoming',
      'topRated': 'Top rated',
      'onTheAir': 'On the air',
      'airingToday': 'Airing today',
      'settings': 'Settings',
      'content': 'Content',
      'movies': 'Movies',
      'series': 'TV Series',
      'language': 'Language',
      'synopsis': 'Synopsis',
      'noSynopsis': 'No synopsis available.',
      'cast': 'Cast',
      'trailer': 'Trailer',
      'similar': 'Similar',
      'releaseDate': 'Release date',
      'searchMovies': 'Search movie',
      'searchSeries': 'Search series',
      'noFavorites': 'No favorites yet',
      'goSearch': 'Search titles',
      'loading': 'Loading catalog...',
    },
    'de': {
      'appName': 'Random Play',
      'ageRating': 'Altersfreigabe',
      'home': 'Start',
      'popular': 'Beliebt',
      'favorites': 'Favoriten',
      'inTheaters': 'Im Kino',
      'upcoming': 'Demnächst',
      'topRated': 'Bestbewertet',
      'onTheAir': 'Aktuell im TV',
      'airingToday': 'Heute im TV',
      'settings': 'Einstellungen',
      'content': 'Inhalt',
      'movies': 'Filme',
      'series': 'Serien',
      'language': 'Sprache',
      'synopsis': 'Handlung',
      'noSynopsis': 'Keine Beschreibung verfügbar.',
      'cast': 'Besetzung',
      'trailer': 'Trailer',
      'similar': 'Ähnliche',
      'releaseDate': 'Erscheinungsdatum',
      'searchMovies': 'Film suchen',
      'searchSeries': 'Serie suchen',
      'noFavorites': 'Noch keine Favoriten',
      'goSearch': 'Titel suchen',
      'loading': 'Katalog wird geladen...',
    },
    'ja': {
      'appName': 'Random Play',
      'ageRating': '年齢制限',
      'home': 'ホーム',
      'popular': '人気',
      'favorites': 'お気に入り',
      'inTheaters': '上映中',
      'upcoming': '公開予定',
      'topRated': '高評価',
      'onTheAir': '放送中',
      'airingToday': '本日放送',
      'settings': '設定',
      'content': 'コンテンツ',
      'movies': '映画',
      'series': 'シリーズ',
      'language': '言語',
      'synopsis': 'あらすじ',
      'noSynopsis': 'あらすじはありません。',
      'cast': 'キャスト',
      'trailer': '予告編',
      'similar': '関連作品',
      'releaseDate': '公開日',
      'searchMovies': '映画を検索',
      'searchSeries': 'シリーズを検索',
      'noFavorites': 'お気に入りはまだありません',
      'goSearch': 'タイトルを検索',
      'loading': '読み込み中...',
    },
    'ar': {
      'appName': 'Random Play',
      'ageRating': 'التصنيف العمري',
      'home': 'الرئيسية',
      'popular': 'الأكثر شعبية',
      'favorites': 'المفضلة',
      'inTheaters': 'في السينما',
      'upcoming': 'قريباً',
      'topRated': 'الأعلى تقييماً',
      'onTheAir': 'يُعرض حالياً',
      'airingToday': 'يُعرض اليوم',
      'settings': 'الإعدادات',
      'content': 'المحتوى',
      'movies': 'أفلام',
      'series': 'مسلسلات',
      'language': 'اللغة',
      'synopsis': 'القصة',
      'noSynopsis': 'لا يوجد وصف متاح.',
      'cast': 'طاقم التمثيل',
      'trailer': 'الإعلان',
      'similar': 'أعمال مشابهة',
      'releaseDate': 'تاريخ الإصدار',
      'searchMovies': 'ابحث عن فيلم',
      'searchSeries': 'ابحث عن مسلسل',
      'noFavorites': 'لا توجد عناصر مفضلة بعد',
      'goSearch': 'ابحث الآن',
      'loading': 'جاري التحميل...',
    },
  };

  String get(String key) => _values[code]?[key] ?? _values['es']![key] ?? key;

  String get appName => get('appName');
  String get ageRating => get('ageRating');
  String get home => get('home');
  String get popular => get('popular');
  String get favorites => get('favorites');
  String get inTheaters => get('inTheaters');
  String get upcoming => get('upcoming');
  String get topRated => get('topRated');
  String get onTheAir => get('onTheAir');
  String get airingToday => get('airingToday');
  String get settings => get('settings');
  String get content => get('content');
  String get movies => get('movies');
  String get series => get('series');
  String get language => get('language');
  String get synopsis => get('synopsis');
  String get noSynopsis => get('noSynopsis');
  String get cast => get('cast');
  String get trailer => get('trailer');
  String get similar => get('similar');
  String get releaseDate => get('releaseDate');
  String get searchMovies => get('searchMovies');
  String get searchSeries => get('searchSeries');
  String get noFavorites => get('noFavorites');
  String get goSearch => get('goSearch');
  String get loading => get('loading');
}
