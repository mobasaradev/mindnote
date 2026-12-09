# MindNote — Smart Notes & AI Writing Assistant

MindNote is a personal note-taking app for Android and iOS with AI-powered
writing help. It works offline first: notes live in a local database and sync
to the cloud.

> **Status:** foundation only. The architecture, infrastructure, design system
> and CI are in place. Product features (notes, folders, tags, search, sync, AI)
> are not built yet. The app currently shows placeholder screens.

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter 3.41.8 / Dart 3.11.5 |
| State management and DI | Riverpod (hand-written providers, no code generation) |
| Routing | GoRouter |
| Local database | Drift (SQLite) |
| Backend | Supabase (auth, Postgres, Edge Functions) |
| HTTP | Dio (for non-Supabase APIs) |
| Models | Freezed + json_serializable |
| Secure storage | flutter_secure_storage |
| Logging | logger, wrapped in `AppLogger` |
| Testing | flutter_test + Mocktail |
| Lints | flutter_lints plus strict analyzer settings |
| CI | GitHub Actions |

`riverpod_generator` is deliberately not used. Its analyzer version range
conflicts with `drift_dev`, and hand-written providers are short and easy to
read.

## Architecture

The code is organised by feature, and each feature follows Clean Architecture
layers:

```
presentation  ──►  domain  ◄──  data
(widgets,          (entities,    (repository implementations,
 providers)         repository    Drift / Supabase / Dio
                    interfaces)   data sources)
```

- **Domain** is pure Dart, with no Flutter, Drift, Dio or Supabase imports.
- **Data** implements the domain's repository interfaces.
- **Presentation** reads providers only and never touches the database or
  network directly.
- Riverpod providers handle dependency injection. Tests override providers
  instead of using global singletons.
- **Local first:** Drift is the source of truth. Supabase is the cloud backend,
  and sync will be added feature by feature.

**Errors.** Repositories return `Result<T>` (`Ok` or `Err`) instead of
throwing. `guard()` catches exceptions and `mapError()` turns them into a
sealed `Failure` (`NetworkFailure`, `UnauthorizedFailure`, `ServerFailure`,
`DatabaseFailure` or `UnknownFailure`). Failure messages are safe to show to
users. Raw exception text never reaches the UI.

**Startup** (`lib/bootstrap.dart`) runs these steps in order:
1. Read the build-time config.
2. Set up the logger and global error hooks.
3. Initialise Supabase, with the session kept in secure storage.
4. Run the app.

If required config is missing, the app shows a "Missing configuration" screen
instead of crashing.

**Routing.** GoRouter sends users to the splash screen, sign-in or home based
on auth state. The redirect rule is a pure function, `authRedirect`, so it can
be unit tested.

## Project structure

```
lib/
  main.dart                 entry point, calls bootstrap()
  bootstrap.dart            startup sequence
  app/                      app widget, config-error screen, router
  core/
    config/                 AppConfig (values from --dart-define-from-file)
    database/               AppDatabase (Drift), migrations
    error/                  Failure types, error mapping, guard()
    logging/                AppLogger with credential redaction
    network/                Dio client with a logging interceptor that hides headers and bodies
    result/                 Result<T> (Ok / Err)
    storage/                secure storage, Supabase session storage
  design_system/
    theme/                  AppTheme (light and dark), AppColors, AppSpacing
    widgets/                shared views: loading, empty, error, AsyncValueView
  features/
    auth/                   auth state and repository; sign-in screen is a placeholder
    home/                   placeholder home screen
    splash/                 splash screen shown while auth state loads
test/                       mirrors lib/; shared helpers in test/helpers/
env/                        build config; only *.example.json is committed
.github/workflows/ci.yml    CI pipeline
```

## Getting started

### Prerequisites

- Flutter 3.41.8 (stable), which includes Dart 3.11.5
- Xcode (for iOS) and/or Android Studio with an Android SDK
- A Supabase project

### Setup

```sh
flutter pub get
cp env/dev.example.json env/dev.json
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define-from-file=env/dev.json
```

Generated files (`*.g.dart`, `*.freezed.dart`) are gitignored. Run
`build_runner` after a fresh clone and whenever you change Drift tables or
Freezed/JSON models. Add `watch` instead of `build` to regenerate as you save
files.

## Environment configuration

Configuration is passed at build time with `--dart-define-from-file`. No
`.env` file is bundled into the app.

| Key | Required | Description |
|---|---|---|
| `ENV` | no | `dev`, `staging` or `prod` (default `dev`) |
| `SUPABASE_URL` | yes | Your Supabase project URL |
| `SUPABASE_PUBLISHABLE_KEY` | yes | Supabase publishable (anon) key |
| `API_BASE_URL` | no | Base URL for any non-Supabase HTTP API used through Dio |

Create one file per environment (`env/dev.json`, `env/staging.json`,
`env/prod.json`). All of them are gitignored except `*.example.json`.

Only public client values belong in these files. The Supabase publishable key
is meant to ship in apps; Row Level Security is what protects the data.
**Never** put a service-role key, AI provider key or any other server secret
in the app. Private API calls go through Supabase Edge Functions.

## Testing and code quality

Run the same checks CI runs before you push:

```sh
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

- Tests never use the network or a real Supabase project. Database tests use
  `AppDatabase.inMemory()`.
- Use `pumpApp` from `test/helpers/` for widget tests.
- The analyzer runs with `strict-casts`, `strict-inference` and
  `strict-raw-types`. Generated files are excluded from analysis.

## CI

GitHub Actions (`.github/workflows/ci.yml`) runs on every pull request and on
pushes to `main`. It installs dependencies, generates code, checks formatting,
runs the analyzer, and runs the tests with coverage.

## Contributing

- Use conventional commit messages: `feat:`, `fix:`, `refactor:`, `test:`,
  `docs:`, `chore:`, `perf:`, `build:`.
- Before writing a new widget, theme value or helper, check
  `design_system/` and `core/` for an existing one.
- Don't hardcode colors, spacing or font sizes. Use `Theme.of(context)` and
  `AppSpacing`.
- Never commit generated files, `env/*.json`, secrets or build output.
- When a Drift table changes, bump `schemaVersion` and add a migration step.
  Never edit existing migration steps.

See [CLAUDE.md](CLAUDE.md) for the full architecture notes and conventions.

## Roadmap

- [x] Project foundation: architecture, design system, error handling, CI
- [ ] Authentication (Supabase)
- [ ] Notes: create, edit, delete, pin, archive
- [ ] Folders and tags
- [ ] Search and filtering
- [ ] Cloud sync (local first, conflict handling)
- [ ] AI assistant: summarise, rewrite, grammar fixes, title and tag suggestions
      (through Supabase Edge Functions)
- [ ] Localization
