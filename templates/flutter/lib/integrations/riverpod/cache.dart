import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '#/constants/cache.dart';

extension CacheForExtension on Ref {
  /// Keeps a result in memory for a while after the last widget stops using it.
  void cacheFor([Duration duration = defaultCacheTime]) {
    if (!mounted) return;
    final link = keepAlive();
    final timer = Timer(duration, link.close);
    onDispose(timer.cancel);
  }
}
