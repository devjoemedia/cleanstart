import '{{material}}';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '#/constants/tokens.dart';
import '#/content/menu_content.dart';
import '#/models/menu_item.dart';
import '#/providers/queries/menu_query.dart';
import '#/widgets/menu/menu_error.dart';
import '#/widgets/menu/menu_item_card.dart';
import '#/widgets/menu/menu_loading.dart';

class MenuList extends ConsumerWidget {
  const MenuList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = menuQuery(null);
    return ref
        .watch(query)
        .when(
          loading: () => const MenuLoading(),
          error: (error, _) => MenuError(
            message: '$error',
            onRetry: () => ref.invalidate(query),
          ),
          data: (items) => RefreshIndicator(
            // A failed refresh shows through the error state above, so it is not thrown again here.
            onRefresh: () async {
              try {
                final _ = await ref.refresh(query.future);
              } on Exception catch (_) {}
            },
            child: _list(context, items),
          ),
        );
  }

  Widget _list(BuildContext context, List<MenuItem> items) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(Spacing.xl),
      itemCount: items.isEmpty ? 2 : items.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: Spacing.lg),
      itemBuilder: (_, index) {
        if (index == 0) return Text(menuContent.intro, style: muted);
        if (items.isEmpty) return Text(menuContent.empty, style: muted);
        return MenuItemCard(item: items[index - 1]);
      },
    );
  }
}
