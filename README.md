# QuestApp

QuestApp is a Flutter application scaffolded with **Material 3**, a **feature-first** architecture, and **FlutterFlow compatibility** in mind.

## Getting started

```bash
flutter pub get
flutter run -d chrome   # Web (no Android SDK required)
flutter run -d windows  # Windows desktop
```

## Architecture

This project combines feature-first organization with FlutterFlow export conventions:

- **`lib/features/`** — Feature modules (UI, models, and future domain/data layers)
- **`lib/flutter_flow/`** — FlutterFlow utility layer and navigation helpers
- **`lib/components/`** — Shared widgets exported by FlutterFlow
- **`lib/custom_code/`** — Custom actions and widgets (protected from overwrites)
- **`lib/backend/`** — API and schema scaffolding (Firebase not configured yet)
- **`lib/actions/`** — App-level action blocks
- **`lib/core/`** — Cross-cutting utilities

## FlutterFlow workflow

1. Export code from FlutterFlow using the CLI or dashboard.
2. Paste page/component widgets into the matching feature folder under `lib/features/`.
3. Place shared components in `lib/components/`.
4. Put custom actions/widgets in `lib/custom_code/`.
5. Add `flutterflow_ui` from pub.dev when a version compatible with your Flutter SDK is available, then replace local `/flutter_flow/` utility imports with `package:flutterflow_ui/flutterflow_ui.dart`.
6. Files listed in `.flutterflowignore` are preserved during re-exports.

## Material 3

The app theme is defined in `lib/app/theme/app_theme.dart` with `useMaterial3: true` and seed-based color schemes for light and dark modes.

## Status

- Git initialized
- Firebase: not configured
- Android SDK: not required for web/desktop development

## Project info

- **Package name:** `quest_app`
- **Organization:** `com.questapp`
- **Platforms:** Android, iOS, Web, Windows
