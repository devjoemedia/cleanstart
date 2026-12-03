import '{{material}}';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '#/content/menu_content.dart';
import '#/core/errors.dart';
import '#/integrations/riverpod/app_scope.dart';
import '#/providers/queries/menu_query.dart';
import '#/screens/menu_screen.dart';
import '#/widgets/menu/menu_error.dart';

void main() {
  testWidgets('shows a loading state, then the menu', (tester) async {
    await tester.pumpWidget(
      const AppScope(child: MaterialApp(home: MenuScreen())),
    );
    expect(find.text(menuContent.loading), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Flat white'), findsOneWidget);
    expect(find.text('£3.40'), findsOneWidget);
    expect(find.text(menuContent.unavailable), findsOneWidget);
  });

  testWidgets('shows the empty state', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuQuery(null).overrideWith((ref) async => [])],
        child: const MaterialApp(home: MenuScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(menuContent.empty), findsOneWidget);
  });

  testWidgets('shows a safe error message and retries', (tester) async {
    var attempts = 0;
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          menuQuery(null).overrideWith((ref) async {
            attempts++;
            throw const AppException('Failed to load the menu');
          }),
        ],
        child: const MaterialApp(home: MenuScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(MenuError), findsOneWidget);
    expect(find.text('Failed to load the menu'), findsOneWidget);

    await tester.tap(find.text(menuContent.retry));
    await tester.pumpAndSettle();
    expect(attempts, 2);
  });
}
