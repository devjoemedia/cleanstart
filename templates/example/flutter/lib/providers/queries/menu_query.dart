import 'package:flutter_riverpod/flutter_riverpod.dart';

import '#/core/errors.dart';
import '#/data/menu_data.dart';
import '#/integrations/riverpod/cache.dart';
import '#/models/menu_item.dart';

Future<List<MenuItem>> _fetchMenu(String? category) =>
    withErrorHandling(() async {
      // Simulated latency; swap both lines for httpClient.get('/menu') and MenuItem.fromJson.
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return getMenu(category);
    }, 'Failed to load the menu');

/// Reads the menu from the mock-data seam; null means every category.
/// Author: {{author}}
final menuQuery = FutureProvider.autoDispose.family<List<MenuItem>, String?>((
  ref,
  category,
) async {
  final items = await _fetchMenu(category);
  ref.cacheFor();
  return items;
});
