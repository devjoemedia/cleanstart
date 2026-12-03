import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The only ProviderScope in the app; it wraps the root widget in main.dart.
class AppScope extends StatelessWidget {
  const AppScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // HttpClient already retries; a second layer here would hide errors from the user.
    return ProviderScope(retry: (_, _) => null, child: child);
  }
}
