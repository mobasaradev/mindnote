# MindNote

Flutter note-taking app (Android/iOS). Feature-first Clean Architecture.
Local-first: Drift/SQLite is the source of truth; Supabase provides auth and
cloud backend. Built so far: theme/design system; splash and the 4-page welcome flow
(completion stored in `app_meta`); UI-only auth screens (Sign In and Sign Up just
open Home, marked `TODO(auth)`; Google/Apple/Change Password are inert); Home and
Search, the Notes tab, note details and the transcript reader on sample data (repositories behind interfaces, to be
swapped for Drift-backed ones); and the UI-only recording session (the Meetings tab opens
it; nothing is recorded). Auth logic, recording and real note storage come later.

## Stack
Riverpod (hand-written providers, no riverpod_generator: it conflicts with
drift_dev's analyzer range), GoRouter, Dio, Drift, Supabase, Freezed +
json_serializable, flutter_secure_storage, Logger, flutter_test + Mocktail.

## Commands
```
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # after changing Drift tables or Freezed/JSON models
dart format lib test
flutter analyze
flutter test
flutter run --dart-define-from-file=env/dev.json           # copy env/dev.example.json first
```
Generated files (`*.g.dart`, `*.freezed.dart`) are gitignored and never edited.

## Layout
- `lib/app/` app widget, router, config-error screen
- `lib/core/` cross-feature infrastructure: config, error, result, logging, network, storage, database
- `lib/core/theme/` Figma-derived tokens (colors, type, spacing, radii, shadows) and `AppTheme`; `lib/core/widgets/` shared widgets (use these before writing new ones); `lib/core/constants/` asset paths
- `lib/features/<name>/{data,domain,presentation}/`; presentation = screens + `controllers/` + `widgets/` (current: `splash`, `welcome`, `auth` UI-only screens plus a data skeleton, `home`, `search`, `session`, and `notes` = Notes tab, note details, transcript reader and shared note types)
- `test/` mirrors `lib/`; shared helpers in `test/helpers/`

## Rules
Read the relevant file in `.claude/rules/` before working in that area:
- `architecture.md` layers, dependencies, features
- `design-system.md` Figma tokens, fonts, assets, shared components
- `flutter-widgets.md` widget and theming conventions
- `state-and-data.md` Riverpod, errors, Drift
- `security.md` secrets, tokens, logging
- `testing.md` test conventions
- `git-and-ci.md` pre-commit checklist

Before finishing any task: format, `flutter analyze` clean, tests pass. Do not
claim verification you did not run. Do not modify unrelated files.
