class AgeRatings {
  static String format({
    required String country,
    required String rawRating,
    required bool isTv,
  }) {
    final cert = rawRating.trim();
    if (cert.isEmpty) return 'NR';

    switch (country.toUpperCase()) {
      case 'DE':
        return cert.toUpperCase().startsWith('FSK') ? cert : 'FSK $cert';
      case 'EG':
        return mapUsToEgypt(cert, isTv: isTv);
      default:
        return _withAgeHint(cert);
    }
  }

  static String _withAgeHint(String cert) {
    switch (cert.toUpperCase()) {
      case 'AA':
      case 'A':
      case 'G':
      case 'TV-G':
      case 'TV-Y':
        return '$cert (TP)';
      case 'PG':
      case 'TV-PG':
        return '$cert (+10)';
      case 'B':
      case 'PG12':
        return '$cert (+12)';
      case 'PG-13':
        return '$cert (+13)';
      case 'TV-14':
        return '$cert (+14)';
      case 'B15':
      case 'R15+':
        return '$cert (+15)';
      case 'R':
        return '$cert (+17)';
      case 'C':
      case 'D':
      case 'NC-17':
      case 'TV-MA':
      case 'R18+':
        return '$cert (+18)';
      default:
        return cert;
    }
  }

  static String mapUsToEgypt(String usRating, {required bool isTv}) {
    final upper = usRating.trim().toUpperCase();
    if (upper.isEmpty) return 'NR';

    if (isTv) {
      switch (upper) {
        case 'TV-Y':
        case 'TV-Y7':
        case 'TV-G':
          return 'General';
        case 'TV-PG':
          return '+12';
        case 'TV-14':
          return '+16';
        case 'TV-MA':
          return '+18';
        default:
          return 'NR';
      }
    } else {
      switch (upper) {
        case 'G':
        case 'PG':
          return 'General';
        case 'PG-13':
          return '+12';
        case 'R':
          return '+16';
        case 'NC-17':
          return '+18';
        default:
          return 'NR';
      }
    }
  }
}