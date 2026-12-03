import '{{material}}';

import '#/constants/tokens.dart';
import '#/content/menu_content.dart';
import '#/widgets/common/app_icon.dart';

class MenuError extends StatelessWidget {
  const MenuError({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      liveRegion: true,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(Spacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: Spacing.md,
            children: [
              AppIcon(IconName.alert, color: theme.colorScheme.error),
              Text(menuContent.error, style: theme.textTheme.titleMedium),
              Text(message, textAlign: TextAlign.center),
              FilledButton(onPressed: onRetry, child: Text(menuContent.retry)),
            ],
          ),
        ),
      ),
    );
  }
}
