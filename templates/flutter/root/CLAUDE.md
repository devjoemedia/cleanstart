<!-- cleanstart -->
# CLAUDE.md — {{projectName}}

{{#hasDescription}}{{description}}{{/hasDescription}}{{^hasDescription}}<Two sentences: what the product is and who it's for.>{{/hasDescription}} Core domains: <list>.

## 1. Stack

- **Flutter** and **Dart**, with Material 3
- **Riverpod** for server state (`FutureProvider`) and shared client state (`Notifier`)
- **package:http** behind one `HttpClient`, with a timeout, retries and typed errors
- **flutter_lints**, plus `always_use_package_imports` and `prefer_single_quotes`

## 2. Commands

| Task | Command |
| --- | --- |
| Run | `flutter run` (add `-d chrome` for web) |
| Run against an API | `flutter run --dart-define=API_URL=https://api.example.com` |
| Analyze | `flutter analyze` |
| Tests | `flutter test` |
| Format | `dart format .` |
| Add a package | `flutter pub add <package>` |

Every change passes `flutter analyze`, `flutter test` and `dart format` before it is done.

## 3. File & code conventions (required)

- **snake_case file names**: `menu_item_card.dart`, `http_client.dart`.
- **Domain suffixes**: `menu_query.dart` for reads, `orders_mutation.dart` for writes, `menu_data.dart`, `menu_content.dart`, `menu_screen.dart`.
- **One public widget per file.** Split a widget out once its build method gets hard to read.
- **Comments are two lines at most** and explain why, not what. Providers and services get a short `///` header with a one-line purpose and the author.
- **`package:` imports only** (`import '#/core/http_client.dart';`). No relative imports.
- **Nothing user-visible is hardcoded in a widget.** Copy lives in `content/`, records in `data/`.
- Use `const` constructors wherever possible. Delete dead code; don't comment it out.

## 4. Folder structure

```
lib/
├── main.dart      runApp(), AppScope and MaterialApp
├── screens/       one file per screen
├── routes/        app_routes.dart lists every named route
├── widgets/
│   ├── common/    shared across screens (app_icon.dart lives here)
│   ├── layout/    screen wrappers, headers, tab bars
│   ├── ui/        buttons, inputs and other primitives
│   └── <screen>/  screen-specific widgets{{#example}}, e.g. menu/{{/example}}
├── content/       static screen copy, typed
├── data/          dynamic records, typed, with accessor functions
├── models/        domain models (single source of truth for shapes)
├── providers/
│   ├── queries/   reads, grouped by domain
│   └── mutations/ writes, grouped by domain
├── stores/        client state (Notifier classes)
├── core/          errors, http_client
├── constants/     app name, cache time, env, feature flags, tokens
├── theme/         app_theme.dart
└── integrations/  riverpod/ (app_scope.dart, cache.dart)
```

## 5. App wiring

- `AppScope` in `integrations/riverpod/app_scope.dart` holds the **only** `ProviderScope`. It wraps the root widget in `main.dart`. Don't add another outside tests.
- `AppScope` turns off Riverpod's automatic retry, because `HttpClient` already retries.
- Query providers call `ref.cacheFor()` after a successful fetch, so results stay in memory for a while after the screen closes.
- `MaterialApp` takes `AppTheme.light`, `AppTheme.dark` and `appRoutes`. Open a screen with `Navigator.pushNamed(context, '/orders')`.

## 6. Data & content — the CMS-ready seam

- `models/` first: write the classes before building a screen.
- `content/<screen>_content.dart`: plain values only (no widgets or functions). Icons are `IconName` values, mapped in `widgets/common/app_icon.dart`.
- `data/<domain>_data.dart`: typed lists with small accessors (`getOrders`, `getOrderBySlug`). Every record has a stable `id` or `slug`.
- Widgets **never** import from `data/`. They watch a provider in `providers/`, which wraps the fetch in `withErrorHandling`. Going live means changing the fetch body to `httpClient`.

{{#example}}
Worked example (copy it for every new domain, then delete it):

1. `models/menu_item.dart`, `models/menu_content.dart`
2. `data/menu_data.dart` → `getMenu()`, and `content/menu_content.dart`
3. `providers/queries/menu_query.dart` → `menuQuery`
4. `screens/menu_screen.dart`, listed as `/menu` in `routes/app_routes.dart`
5. `widgets/menu/` → loading, empty and error states, tested in `test/menu_screen_test.dart`
{{/example}}
{{^example}}
Every new domain follows the same five steps:

1. `models/order.dart`
2. `data/orders_data.dart` → `getOrders()`, and `content/orders_content.dart`
3. `providers/queries/orders_query.dart` → `ordersQuery` (wrap the fetch in `withErrorHandling`)
4. `screens/orders_screen.dart`, listed in `routes/app_routes.dart`
5. `widgets/orders/` → loading, empty and error states, with a widget test
{{/example}}

## 7. Styling & design

- Brand tokens live in `constants/tokens.dart`: a light and dark `Palette`, plus `Spacing` and `Radii` scales.
- Widgets get colours and text styles from `Theme.of(context)` and sizes from `Spacing` / `Radii`. **Never a raw `Color` or magic number in a widget.**

## 8. Accessibility (required on every screen)

Icon-only buttons have a `tooltip`. Loading and error states are live regions (`Semantics(liveRegion: true)`). Decorative icons use `AppIcon`, which hides them from screen readers. Text still fits at large font sizes.

## 9. Skills

List the agent skills in `.claude/skills/` and when to use each one.

## 10. Authorship

Providers and services carry a doc header:

```dart
/// One-line purpose.
/// Author: {{author}}
```

## 11. Definition of done

- [ ] `flutter analyze` and `flutter test` pass, and `dart format .` changes nothing
- [ ] Runs on iOS and Android, in light and dark mode
- [ ] snake_case files, one public widget per file, comments ≤ 2 lines
- [ ] Data flows through a provider + `data/` accessor
- [ ] No hardcoded copy or data in widgets
- [ ] Icon-only buttons have tooltips
- [ ] Loading, empty and error states handled
