# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Flution AI mobile is the Flutter client (package `flution_ai`) for the Flution web app, an English / IELTS practice product. The web app is the reference for behavior: endpoints, response shapes, the voice session flow, icons and colors mirror it, and doc comments often name the web counterpart.

## Commands

The project pins **Flutter 3.32.0** (`.fvmrc`). The `flutter` on PATH may be much newer, and running it rewrites `pubspec.lock` / `analysis_options.yaml` and can resolve packages that 3.32.0 cannot build. Use `fvm flutter` / `fvm dart`, or if `fvm` is not on PATH, the SDK directly:

```powershell
$fl = "$env:USERPROFILE\fvm\versions\3.32.0\bin"
& "$fl\flutter.bat" pub get
& "$fl\flutter.bat" analyze --no-pub
& "$fl\flutter.bat" test --no-pub
& "$fl\flutter.bat" test --no-pub test/features/coach/coach_test.dart
& "$fl\flutter.bat" test --no-pub --plain-name "coach profile"
& "$fl\dart.bat" format .
& "$fl\dart.bat" run build_runner build --delete-conflicting-outputs
& "$fl\flutter.bat" run --flavor dev -t lib/apps/main_dev.dart
```

- Flavors are `dev`, `stag`, `prod`; always pass both `--flavor` and the matching `-t lib/apps/main_<flavor>.dart`. There is no `lib/main.dart`. Flavors are defined for Android only; the iOS project has just the `Runner` scheme.
- The `Makefile` wraps these (`make gen`, `test`, `lint`, `run dev`), but `gen`, `test`, `lint` and `format` call the bare PATH `flutter` / `dart`, so do not use them unless PATH points at 3.32.0.
- `.env.dev`, `.env.stag`, `.env.prod` are gitignored but declared as assets, so all three must exist for a build. Copy from `.env.example`. They ship inside the app, so no secrets.

### Dependency constraints

Several versions in `pubspec.yaml` are deliberately held back, and the comments there say why (Dart / Android Gradle Plugin limits, the `protobuf` override for `livekit_client`). Read them before upgrading, and check a new package's minimum Flutter version against 3.32.0.

## Architecture

`lib/features/<feature>/{data,domain,presentation}` on a shared `lib/core` (network, DI, errors, config), `lib/design_system` and `lib/local_storage`.

`README.md` is a leftover from the base template. Its layering rules hold, but its paths (`core/router`, `core/theme`, `core/errors`), event-based BLoCs, `mockito` / `bloc_test` and `equatable` do not match this code.

### Startup and DI

`lib/apps/main_<flavor>.dart` loads its `.env` file and calls `initialSetup` in `apps/app.dart`. `DependencyManager.inject` registers the flavor's `BaseConfig` by hand, then runs the `injectable` graph. Resolve with `locator<T>()`. Third-party objects (Dio, secure storage, connectivity) are provided by `core/di/register_module.dart`.

`VoiceSessionCubit` takes the route's `sessionId` / `topicId` as `@factoryParam`s: `locator<VoiceSessionCubit>(param1: id, param2: topicId)`.

### Data flow

Cubits only (no event-based Bloc): `Cubit → UseCase → Repository interface → RepositoryImpl → RemoteDataSource → Dio`.

- Data sources are hand-written `Dio` calls (`retrofit` is in pubspec but unused). Paths go in `core/network/api_endpoints.dart`, relative to `BASE_URL`.
- Responses are wrapped in `{result: ...}`. Models expose top-level `xFromResponse(Object? body)` parsers that use `responseResult` (`features/home/data/models/response_result.dart`), throw `FormatException` on a bad shape, and convert to domain entities with `toEntity()`.
- Repositories wrap each call in `guardApiCall`, returning `Either<ApiFailure, T>` (dartz).
- Screen loads fetch several endpoints in parallel and tolerate partial failure: a failed part becomes `null` in the entity (see `LoadHomeUseCase`), and `HomeCubit` keeps previously loaded parts when a reload fails.

### Networking and session

`core/network/dio_factory.dart` installs logging (non-release), `AuthInterceptor`, then `ErrorInterceptor`; the order matters.

- `AuthInterceptor` attaches the bearer token, refreshes on expiry or 401 (concurrent requests share one refresh, done on a separate Dio), and ends the session only when the server rejects the refresh or the account is suspended. Network errors and 5xx keep the session.
- Endpoints that must not carry a token go in `ApiEndpoints.public`.
- `ErrorInterceptor` puts an `ApiFailure` into `DioException.error`.
- Ending a session emits on `AuthSession.onExpired`, which makes GoRouter re-run its redirect to `/login`.

### Navigation

All routes, and the `BlocProvider` for each screen, live in `lib/apps/routes/app_router.dart`. Pages take navigation as callbacks (`onStartMode`, `onLogout`, ...) wired there rather than routing themselves.

The five tabs are a `StatefulShellRoute.indexedStack` inside `MainShell` (in `features/home`), which shows a bottom nav on narrow screens and a sidebar from `AppBreakpoints.sidebar` up. `/voice-chat/session` sits outside the shell to be full screen.

Google login is a browser redirect that returns through an Android App Link. The host in `GOOGLE_REDIRECT_URI` must match that flavor's `authRedirectHost` in `android/app/build.gradle.kts` and serve `/.well-known/assetlinks.json`.

### Voice session

`VoiceSessionCubit` ports the web's `useImmersiveSpeakingSession`, delegating to `SessionLoader` (setup calls), `SessionConnection` (room and agent timeout), `TranscriptRecorder` (message saving order) and `TurnCounter`, all in `presentation/bloc/`. Audio goes through a LiveKit room, abstracted as `VoiceRoom` (`domain/services/voice_room.dart`); the agent exchanges typed JSON messages over the data channel (`context.setup`, `transcript.final`, `response.chunk`, ...). The app, not the agent, saves the transcript to the server, and the learner's message must be saved before the AI reply. Tests drive this with a fake room and fake repository (`test/features/voice_chat/voice_session_page_test.dart`).

### Design system

- Colors, spacing, radius and typography are `ThemeExtension`s, read with `Theme.of(context).extension<AppColorsExtension>()!` and siblings. Raw values live in `design_system/theme/tokens/`. The default theme mode is light, since the web has no dark UI.
- Icons are SVGs rendered with `AppIcon`, named in `AppIcons`, `LucideIcons` or `PhosphorIcons` (`design_system/icons/app_icons.dart`). Only `currentColor` parts take the tint.

## Conventions

- Generated files are committed and never hand-edited: `*.freezed.dart`, `*.g.dart`, `core/di/injection.config.dart`, `lib/gen/`. Rerun `build_runner` after changing freezed / JSON models, `injectable` annotations or assets.
- Code comments, doc comments and test names are written in Vietnamese; UI strings are English.
- Imports use `package:flution_ai/...`.
