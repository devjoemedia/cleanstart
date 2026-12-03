# 00 — Setup

Plans live in `docs/`, numbered in the order they're decided (`01-auth.md`, `02-checkout.md`…). Write the plan before the code for anything bigger than a feature. Keep each one short and specific.

## Goal

{{#hasDescription}}{{description}}{{/hasDescription}}{{^hasDescription}}<What this project is for, in two sentences.>{{/hasDescription}}

## Done so far

- [x] Project scaffolded with Flutter
- [x] Folder structure, package imports, brand theme and Riverpod (cleanstart)
{{#example}}
- [x] Example slice: menu model → data → query provider → screen → widgets
{{/example}}
- [ ] Set the app icon, splash screen and display name for each platform (`android:label`, `CFBundleDisplayName`…)
- [ ] Fine-tune the brand tokens in `lib/constants/tokens.dart` (primary is {{primary}})
- [ ] Pass `--dart-define=API_URL=…` when the API is live
{{#example}}
- [ ] Write the first real domain by copying the menu slice
- [ ] Delete the menu example once a real domain replaces it
{{/example}}
{{^example}}
- [ ] Write the first real domain: model → data → query provider → screen → widgets
{{/example}}

## Decisions

| Decision | Why |
| --- | --- |
| | |

## Open questions

-
