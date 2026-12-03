import '{{material}}';

import '#/constants/tokens.dart';
import '#/content/menu_content.dart';

class MenuLoading extends StatelessWidget {
  const MenuLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: Spacing.md,
          children: [
            const CircularProgressIndicator(),
            Text(menuContent.loading),
          ],
        ),
      ),
    );
  }
}
