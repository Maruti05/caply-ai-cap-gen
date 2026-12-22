# Caply – Agent Guide

## What this is

AI-powered social media caption/bio/quote generator. No backend, no auth, no database — all state is local via `SharedPreferences`. Groq API (openai/gpt-oss-20b) via REST.

## Key structure

```
lib/
  main.dart                 # Entrypoint: dotenv → prefs → consent → AdMob → run
  core/
    theme/app_theme.dart    # Material 3 light + dark, Google Fonts (Plus Jakarta Sans, Manrope)
    utils/ai_service.dart   # Groq API client, retry logic, JSON + fallback parsing
    services/
      admob_service.dart    # Singleton, auto test IDs in debug, production IDs in release
      consent_manager.dart  # GDPR consent form
    providers/theme_provider.dart  # ChangeNotifier, persisted to SharedPreferences
    widgets/ad_banner_widget.dart  # Adaptive anchored banner with retry
  features/
    navigation/main_screen.dart    # 4-tab bottom nav (Captions/Bios/Quotes/Saved)
    tabs/caption_tab.dart          # PlatformContentTab for captions
    tabs/bio_tab.dart              # PlatformContentTab for bios
    tabs/quote_tab.dart            # Custom tab with quote categories
    tabs/platform_content_tab.dart # Shared platform-selector widget
    input/input_screen.dart        # Prompt + style/emoji/hashtag toggles → AiService
    result/result_screen.dart      # Copy / share / ❤️-save results
    saved/saved_screen.dart        # TabBarView of grouped saved items, swipe-to-delete
    settings/settings_screen.dart  # Theme mode picker, share, rate, privacy policy
```

## Commands

| Action | Command |
|--------|---------|
| Run | `flutter run` |
| Analyze | `flutter analyze` |
| Format | `dart format .` |
| Test all | `flutter test` |
| Test single | `flutter test test/path/to_test.dart` |
| Build APK | `flutter build apk --release` |
| Build iOS | `flutter build ios --release` |

## State management

- **Provider** (`ChangeNotifierProvider`) — only for `ThemeProvider` (theme mode persisted in SharedPreferences)
- **flutter_hooks** (`useState`, `useMemoized`) — for ephemeral local state in widgets (selected tab, selected platform, etc.)
- Everything else is stateless or local `StatefulWidget` state

## Dev quirks

- `assets/app.env` required with `GROQ_API_KEY` and `GROQ_API_URL` (copy from tracked `assets/app.env.example`). It is gitignored — do not commit real keys. The non-dot filename is intentional: AGP 9's asset merge strips dotfiles such as `.env` from the APK, which leaves the app stuck on the splash screen.
- AdMob production IDs are in `lib/core/services/admob_service.dart:10-13`. Debug builds auto-use Google test IDs.
- Flutter 3.50+: import Material widgets from `package:material_ui/material_ui.dart` (the old `package:flutter/material.dart` is deprecated). Markdown rendering uses `flutter_markdown_plus`.
- Android builds use AGP 9.3.1, Kotlin 2.4.20, and Gradle 9.5. `android/gradle.properties` contains the Flutter migrator flags (`android.newDsl=false`, `android.builtInKotlin=false`) — keep them unless migrating the whole Android setup.
- Edge-to-edge: `MainActivity` extends `FlutterFragmentActivity` and calls `enableEdgeToEdge()` after `super.onCreate()` (needed so Android < 15 also renders edge-to-edge and Play Console detects it). Keep the `androidx.activity.EdgeToEdge` keep rules in `android/app/proguard-rules.pro` or R8 inlines/renames the call and the Play warning returns. Do not set `statusBarColor` / `systemNavigationBarColor` / `systemNavigationBarDividerColor` in `SystemUiOverlayStyle`; those APIs are deprecated on Android 15+. Scaffold bodies without a bottom bar should use `SafeArea(top: false)`.
- `lib/core/theme/app_theme.dart` uses `google_fonts` (requires internet on first run or cached fonts).
- Empty directories: `lib/features/home/` — intentionally unused.

## Lint & conventions

Enforced via `analysis_options.yaml`:
- `prefer_const_constructors`, `prefer_const_declarations`
- `prefer_final_locals`
- `curly_braces_in_flow_control_structures`

Run `dart format .` after writing Dart code.

## Tests

- `test/widget_test.dart` — widget smoke test for `LoadingScreen` (no network required).
- `test/core/utils/ai_service_test.dart` — live integration test that calls the real Groq API. Requires `assets/app.env` (copy from `assets/app.env.example`).

Run both with `flutter test`.
