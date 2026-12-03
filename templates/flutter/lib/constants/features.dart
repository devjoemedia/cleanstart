import '#/constants/env.dart';

// Half-finished sections ship switched off; turn them on with --dart-define=FEATURES=newsletter.
abstract final class Features {
  static final newsletter = featureFlags.contains('newsletter');
}
