// Environment access lives here; pass values with --dart-define=API_URL=https://api.example.com.
const apiUrl = String.fromEnvironment('API_URL');

final featureFlags = const String.fromEnvironment('FEATURES')
    .split(',')
    .map((flag) => flag.trim())
    .where((flag) => flag.isNotEmpty)
    .toSet();
