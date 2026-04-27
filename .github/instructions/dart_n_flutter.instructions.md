---
description: 'Instructions for writing Dart and Flutter code following the official recommendations and the conventions of this project.'
applyTo: '**/*.dart'
---

# Dart and Flutter

Best practices recommended by the Dart and Flutter teams, adapted to this project's architecture.
References: [Effective Dart](https://dart.dev/effective-dart) and [Architecture Recommendations](https://docs.flutter.dev/app-architecture/recommendations).

## Project Overview

This project (`flution_ai`) is a Flutter application with:
- **Architecture**: Clean Architecture — each feature is split into `data/`, `domain/`, and `presentation/` layers.
- **State management**: `flutter_bloc` (Cubit / BLoC). Do NOT use `ChangeNotifier` or `ValueNotifier` for state management.
- **Dependency injection**: `get_it` + `injectable`. Register all dependencies with `@injectable`, `@singleton`, or `@lazySingleton` annotations. Do NOT use `provider` for DI.
- **Navigation**: `go_router` via `AppRouter` in `lib/apps/routes/app_router.dart`.
- **Networking**: `dio` + `retrofit`. Define API clients with `@RestApi` and generate with `build_runner`.
- **Data models**: `freezed` + `json_annotation`. All models must be immutable and use `@freezed`.
- **Functional error handling**: `dartz` — use `Either<Failure, T>` in repositories and use-cases. Never throw exceptions across layer boundaries.
- **Asset generation**: `flutter_gen` — use generated classes (`Assets`, `FontFamily`) from `lib/gen/`. Do NOT use raw string paths for assets.
- **Environment/flavors**: Three flavors — `dev`, `stag`, `prod`. Entry points are `lib/apps/main_dev.dart`, `lib/apps/main_stag.dart`, `lib/apps/main_prod.dart`. Env vars loaded from `.env.<flavor>` via `flutter_dotenv`.
- **Font**: Poppins (all weights available). Use `FontFamily.poppins` from `lib/gen/fonts.gen.dart`.

### Feature Folder Structure

Every feature lives under `lib/features/feature_<name>/` with the following layout:

```
feature_<name>/
  data/
    datasources/   # Remote/local data sources (abstract + impl)
    models/        # API/JSON models annotated with @freezed + @JsonSerializable
    repositories/  # Concrete repository implementations
  domain/
    entities/      # Pure domain entities (use @freezed or plain classes)
    repositories/  # Abstract repository interfaces
    use_cases/     # Single-responsibility use-cases returning Either<Failure, T>
  presentation/
    bloc/          # Cubit or BLoC classes + state/event files
    pages/         # Screen widgets (pure UI, no business logic)
```

Shared code lives in:
- `lib/core/` — config (`BaseConfig`), error types (`ApiFailures`), utilities, constants.
- `lib/design_system/` — theme (`LightTheme`, `DarkTheme`) and reusable widgets.
- `lib/share/` — common helpers, enums, and route constants.
- `lib/local_storage/` — storage abstractions (e.g., `ThemeStorage`).
- `lib/localization/` — ARB-based localization generated via `flutter gen-l10n`.

## Effective Dart

Over the past several years, we've written a ton of Dart code and learned a lot about what works well and what doesn't. We're sharing this with you so you can write consistent, robust, fast code too. There are two overarching themes:

1.  **Be consistent.** When it comes to things like formatting, and casing, arguments about which is better are subjective and impossible to resolve. What we do know is that being *consistent* is objectively helpful.

    If two pieces of code look different it should be because they *are* different in some meaningful way. When a bit of code stands out and catches your eye, it should do so for a useful reason.

2.  **Be brief.** Dart was designed to be familiar, so it inherits many of the same statements and expressions as C, Java, JavaScript and other languages. But we created Dart because there is a lot of room to improve on what those languages offer. We added a bunch of features, from string interpolation to initializing formals, to help you express your intent more simply and easily.

    If there are multiple ways to say something, you should generally pick the most concise one. This is not to say you should `code golf` yourself into cramming a whole program into a single line. The goal is code that is *economical*, not *dense*.

### The topics

We split the guidelines into a few separate topics for easy digestion:

*   **Style** – This defines the rules for laying out and organizing code, or at least the parts that `dart format` doesn't handle for you. The style topic also specifies how identifiers are formatted: `camelCase`, `using_underscores`, etc.

*   **Documentation** – This tells you everything you need to know about what goes inside comments. Both doc comments and regular, run-of-the-mill code comments.

*   **Usage** – This teaches you how to make the best use of language features to implement behavior. If it's in a statement or expression, it's covered here.

*   **Design** – This is the softest topic, but the one with the widest scope. It covers what we've learned about designing consistent, usable APIs for libraries. If it's in a type signature or declaration, this goes over it.

### How to read the topics

Each topic is broken into a few sections. Sections contain a list of guidelines. Each guideline starts with one of these words:

*   **DO** guidelines describe practices that should always be followed. There will almost never be a valid reason to stray from them.

*   **DON'T** guidelines are the converse: things that are almost never a good idea. Hopefully, we don't have as many of these as other languages do because we have less historical baggage.

*   **PREFER** guidelines are practices that you *should* follow. However, there may be circumstances where it makes sense to do otherwise. Just make sure you understand the full implications of ignoring the guideline when you do.

*   **AVOID** guidelines are the dual to "prefer": stuff you shouldn't do but where there may be good reasons to on rare occasions.

*   **CONSIDER** guidelines are practices that you might or might not want to follow, depending on circumstances, precedents, and your own preference.

Some guidelines describe an **exception** where the rule does *not* apply. When listed, the exceptions may not be exhaustive—you might still need to use your judgement on other cases.

This sounds like the police are going to beat down your door if you don't have your laces tied correctly. Things aren't that bad. Most of the guidelines here are common sense and we're all reasonable people. The goal, as always, is nice, readable and maintainable code.

### Rules

#### Style

##### Identifiers

*   DO name types using `UpperCamelCase`.
*   DO name extensions using `UpperCamelCase`.
*   DO name packages, directories, and source files using `lowercase_with_underscores`.
*   DO name import prefixes using `lowercase_with_underscores`.
*   DO name other identifiers using `lowerCamelCase`.
*   PREFER using `lowerCamelCase` for constant names.
*   DO capitalize acronyms and abbreviations longer than two letters like words.
*   PREFER using wildcards for unused callback parameters.
*   DON'T use a leading underscore for identifiers that aren't private.
*   DON'T use prefix letters.
*   DON'T explicitly name libraries.

##### Ordering

*   DO place `dart:` imports before other imports.
*   DO place `package:` imports before relative imports.
*   DO specify exports in a separate section after all imports.
*   DO sort sections alphabetically.

##### Formatting

*   DO format your code using `dart format`.
*   CONSIDER changing your code to make it more formatter-friendly.
*   PREFER lines 80 characters or fewer.
*   DO use curly braces for all flow control statements.

#### Documentation

##### Comments

*   DO format comments like sentences.
*   DON'T use block comments for documentation.

##### Doc comments

*   DO use `///` doc comments to document members and types.
*   PREFER writing doc comments for public APIs.
*   CONSIDER writing a library-level doc comment.
*   CONSIDER writing doc comments for private APIs.
*   DO start doc comments with a single-sentence summary.
*   DO separate the first sentence of a doc comment into its own paragraph.
*   AVOID redundancy with the surrounding context.
*   PREFER starting comments of a function or method with third-person verbs if its main purpose is a side effect.
*   PREFER starting a non-boolean variable or property comment with a noun phrase.
*   PREFER starting a boolean variable or property comment with "Whether" followed by a noun or gerund phrase.
*   PREFER a noun phrase or non-imperative verb phrase for a function or method if returning a value is its primary purpose.
*   DON'T write documentation for both the getter and setter of a property.
*   PREFER starting library or type comments with noun phrases.
*   CONSIDER including code samples in doc comments.
*   DO use square brackets in doc comments to refer to in-scope identifiers.
*   DO use prose to explain parameters, return values, and exceptions.
*   DO put doc comments before metadata annotations.

##### Markdown

*   AVOID using markdown excessively.
*   AVOID using HTML for formatting.
*   PREFER backtick fences for code blocks.

##### Writing

*   PREFER brevity.
*   AVOID abbreviations and acronyms unless they are obvious.
*   PREFER using "this" instead of "the" to refer to a member's instance.

#### Usage

##### Libraries

*   DO use strings in `part of` directives.
*   DON'T import libraries that are inside the `src` directory of another package.
*   DON'T allow an import path to reach into or out of `lib`.
*   PREFER relative import paths.

##### Null

*   DON'T explicitly initialize variables to `null`.
*   DON'T use an explicit default value of `null`.
*   DON'T use `true` or `false` in equality operations.
*   AVOID `late` variables if you need to check whether they are initialized.
*   CONSIDER type promotion or null-check patterns for using nullable types.

##### Strings

*   DO use adjacent strings to concatenate string literals.
*   PREFER using interpolation to compose strings and values.
*   AVOID using curly braces in interpolation when not needed.

##### Collections

*   DO use collection literals when possible.
*   DON'T use `.length` to see if a collection is empty.
*   AVOID using `Iterable.forEach()` with a function literal.
*   DON'T use `List.from()` unless you intend to change the type of the result.
*   DO use `whereType()` to filter a collection by type.
*   DON'T use `cast()` when a nearby operation will do.
*   AVOID using `cast()`.

##### Functions

*   DO use a function declaration to bind a function to a name.
*   DON'T create a lambda when a tear-off will do.

##### Variables

*   DO follow a consistent rule for `var` and `final` on local variables.
*   AVOID storing what you can calculate.

##### Members

*   DON'T wrap a field in a getter and setter unnecessarily.
*   PREFER using a `final` field to make a read-only property.
*   CONSIDER using `=>` for simple members.
*   DON'T use `this.` except to redirect to a named constructor or to avoid shadowing.
*   DO initialize fields at their declaration when possible.

##### Constructors

*   DO use initializing formals when possible.
*   DON'T use `late` when a constructor initializer list will do.
*   DO use `;` instead of `{}` for empty constructor bodies.
*   DON'T use `new`.
*   DON'T use `const` redundantly.

##### Error handling

*   AVOID catches without `on` clauses.
*   DON'T discard errors from catches without `on` clauses.
*   DO throw objects that implement `Error` only for programmatic errors.
*   DON'T explicitly catch `Error` or types that implement it.
*   DO use `rethrow` to rethrow a caught exception.

##### Asynchrony

*   PREFER async/await over using raw futures.
*   DON'T use `async` when it has no useful effect.
*   CONSIDER using higher-order methods to transform a stream.
*   AVOID using Completer directly.
*   DO test for `Future<T>` when disambiguating a `FutureOr<T>` whose type argument could be `Object`.

#### Design

##### Names

*   DO use terms consistently.
*   AVOID abbreviations.
*   PREFER putting the most descriptive noun last.
*   CONSIDER making the code read like a sentence.
*   PREFER a noun phrase for a non-boolean property or variable.
*   PREFER a non-imperative verb phrase for a boolean property or variable.
*   CONSIDER omitting the verb for a named boolean parameter.
*   PREFER the "positive" name for a boolean property or variable.
*   PREFER an imperative verb phrase for a function or method whose main purpose is a side effect.
*   PREFER a noun phrase or non-imperative verb phrase for a function or method if returning a value is its primary purpose.
*   CONSIDER an imperative verb phrase for a function or method if you want to draw attention to the work it performs.
*   AVOID starting a method name with `get`.
*   PREFER naming a method `to...()` if it copies the object's state to a new object.
*   PREFER naming a method `as...()` if it returns a different representation backed by the original object.
*   AVOID describing the parameters in the function's or method's name.
*   DO follow existing mnemonic conventions when naming type parameters.

##### Libraries

*   PREFER making declarations private.
*   CONSIDER declaring multiple classes in the same library.

##### Classes and mixins

*   AVOID defining a one-member abstract class when a simple function will do.
*   AVOID defining a class that contains only static members.
*   AVOID extending a class that isn't intended to be subclassed.
*   DO use class modifiers to control if your class can be extended.
*   AVOID implementing a class that isn't intended to be an interface.
*   DO use class modifiers to control if your class can be an interface.
*   PREFER defining a pure `mixin` or pure `class` to a `mixin class`.

##### Constructors

*   CONSIDER making your constructor `const` if the class supports it.

##### Members

*   PREFER making fields and top-level variables `final`.
*   DO use getters for operations that conceptually access properties.
*   DO use setters for operations that conceptually change properties.
*   DON'T define a setter without a corresponding getter.
*   AVOID using runtime type tests to fake overloading.
*   AVOID public `late final` fields without initializers.
*   AVOID returning nullable `Future`, `Stream`, and collection types.
*   AVOID returning `this` from methods just to enable a fluent interface.

##### Types

*   DO type annotate variables without initializers.
*   DO type annotate fields and top-level variables if the type isn't obvious.
*   DON'T redundantly type annotate initialized local variables.
*   DO annotate return types on function declarations.
*   DO annotate parameter types on function declarations.
*   DON'T annotate inferred parameter types on function expressions.
*   DON'T type annotate initializing formals.
*   DO write type arguments on generic invocations that aren't inferred.
*   DON'T write type arguments on generic invocations that are inferred.
*   AVOID writing incomplete generic types.
*   DO annotate with `dynamic` instead of letting inference fail.
*   PREFER signatures in function type annotations.
*   DON'T specify a return type for a setter.
*   DON'T use the legacy typedef syntax.
*   PREFER inline function types over typedefs.
*   PREFER using function type syntax for parameters.
*   AVOID using `dynamic` unless you want to disable static checking.
*   DO use `Future<void>` as the return type of asynchronous members that do not produce values.
*   AVOID using `FutureOr<T>` as a return type.

##### Parameters

*   AVOID positional boolean parameters.
*   AVOID optional positional parameters if the user may want to omit earlier parameters.
*   AVOID mandatory parameters that accept a special "no argument" value.
*   DO use inclusive start and exclusive end parameters to accept a range.

##### Equality

*   DO override `hashCode` if you override `==`.
*   DO make your `==` operator obey the mathematical rules of equality.
*   AVOID defining custom equality for mutable classes.
*   DON'T make the parameter to `==` nullable.

---

## Project Architecture Guidelines

These guidelines are specific to this project and take precedence over the generic Flutter architecture recommendations above.

### Clean Architecture Layers

This project uses Clean Architecture. Every feature **must** follow the three-layer split:

#### Domain layer (`domain/`)
**Strongly recommend**

- Contains abstract repository interfaces, pure entities, and use-cases.
- No Flutter or third-party imports — only `dartz` and `equatable`/`freezed`.
- Use-cases accept parameters and return `Future<Either<Failure, T>>`.
- One use-case class per operation (e.g., `LoginUseCase`, `GetUserUseCase`).

#### Data layer (`data/`)
**Strongly recommend**

- Contains concrete repository implementations, data sources (remote/local), and JSON models.
- All API models must use `@freezed` + `@JsonSerializable` and have a `.toEntity()` method to convert to domain entities.
- Data sources must be abstract interfaces with concrete implementations. Register with `get_it`/`injectable`.
- Repositories must catch exceptions from data sources and map them to `Failure` objects using `dartz`'s `Either`.

#### Presentation layer (`presentation/`)
**Strongly recommend**

- Contains BLoC/Cubit classes and page/screen widgets.
- Pages must be "dumb" — all logic lives in the Cubit/BLoC.
- Cubits/BLoCs call use-cases, never repositories directly.
- State classes use `@freezed` with `initial`, `loading`, `success`, and `failure` states.

### State Management with BLoC
**Strongly recommend**

- Use `flutter_bloc`. Do **not** use `ChangeNotifier`, `ValueNotifier`, or `setState` for feature state.
- Prefer `Cubit` for simple state, `Bloc` for event-driven flows.
- Use `BlocBuilder`, `BlocListener`, and `BlocConsumer` in widgets.
- State classes must be immutable (use `@freezed`).

Example Cubit state pattern:
```dart
@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = _Loading;
  const factory LoginState.success(UserEntity user) = _Success;
  const factory LoginState.failure(String message) = _Failure;
}
```

### Dependency Injection with get_it + injectable
**Strongly recommend**

- Register all classes with `@injectable`, `@singleton`, or `@lazySingleton`.
- Use `@module` for third-party registrations (e.g., `Dio`, `FlutterSecureStorage`).
- Never use `provider` for DI. Use `locator<T>()` (the `get_it` instance) to resolve dependencies.
- Run `make gen` (or `dart run build_runner build`) after adding new injectable classes.

### Functional Error Handling with dartz
**Strongly recommend**

- Repository interfaces return `Future<Either<Failure, T>>`.
- Use `Left(failure)` for errors and `Right(value)` for success.
- Use `fold`, `map`, or `flatMap` to handle results in use-cases and cubits.
- Never propagate raw exceptions across layer boundaries.

### Networking with Retrofit + Dio
**Recommend**

- Define API endpoints as `@RestApi` abstract classes in `data/datasources/`.
- Annotate methods with `@GET`, `@POST`, etc. from `retrofit`.
- Generate with `build_runner`. Committed generated files have suffix `*.g.dart`.
- Dio interceptors for auth headers and error handling must live in `lib/network/`.

### Immutable Models with freezed
**Strongly recommend**

- All data models (API and domain entities) must be immutable and annotated with `@freezed`.
- API models also use `@JsonSerializable` (via `@Freezed(fromJson: true, toJson: true)`).
- Always run `make gen` after modifying a `@freezed` class.
- Do not manually edit `*.freezed.dart` or `*.g.dart` files.

### Navigation with go_router
**Strongly recommend**

#### Router setup

- `AppRouter` lives in `lib/apps/routes/app_router.dart`. It is instantiated once in `_MyAppState.initState()` via `AppRouter.createRouter()`.
- All `GoRoute` entries are registered inside `AppRouter.createRouter()`. Every new screen must be added there.
- Use `_buildPageWithTransition` (fade, 300 ms) for the default page transition. Use `_buildPageWithSlideTransition` or `_buildPageWithNoTransition` for specific cases.
- For auth-driven redirects, pass a `refreshListenable` using `GoRouterRefreshStream` (already defined in the same file) wrapping an auth stream.

#### Route constants — AppRoutes

All route names and paths are declared as `static const String` in `lib/share/routes/app_routes.dart` (`AppRoutes` class). **Never hard-code a path string in a widget or cubit.**

| Constant type | Example |
|---|---|
| Route name | `AppRoutes.login` → `'login'` |
| Route path | `AppRoutes.loginPath` → `'/login'` |
| Path param key | `AppRoutes.userIdParam` → `'userId'` |

When adding a new route, always add both the name constant and the path constant to `AppRoutes`.

#### Navigation helpers

`AppRoutes` also provides static navigation helpers that wrap `context.go()` / `context.push()`. Prefer these helpers in pages over calling `context.go()` directly:

```dart
// Preferred — use the helper
AppRoutes.navigateToHome(context);

// For routes without a helper yet, use the named route
context.goNamed(AppRoutes.profile, pathParameters: {AppRoutes.userIdParam: userId});
```

Use `context.go()` (replace stack) for top-level transitions (e.g., login → home) and `context.push()` (stack) for detail screens.

### Assets and Fonts
**Strongly recommend**

- Use generated `Assets` class from `lib/gen/assets.gen.dart` for all image/icon references.
- Use `FontFamily.poppins` from `lib/gen/fonts.gen.dart` instead of the raw string `'Poppins'`.
- Never use raw asset path strings. Always use the generated accessors.
- After adding a new asset to `pubspec.yaml`, run `make gen` to regenerate.

### Environment Configuration
**Strongly recommend**

- Environment variables are loaded from `.env.dev`, `.env.stag`, or `.env.prod` by `flutter_dotenv`.
- Access config via `BaseConfig` (in `lib/core/config/base_config.dart`), not directly via `dotenv.env`.
- Never commit real secrets to the `.env.*` files.

### Naming Conventions

Follow these naming patterns consistently:

| Component | Convention | Example |
|---|---|---|
| Feature folder | `feature_<name>` | `feature_auth` |
| Cubit | `<Name>Cubit` | `LoginCubit` |
| BLoC | `<Name>Bloc` | `AuthBloc` |
| State | `<Name>State` | `LoginState` |
| Use-case | `<Name>UseCase` | `LoginUseCase` |
| Repository interface | `<Name>Repository` | `AuthRepository` |
| Repository impl | `<Name>RepositoryImpl` | `AuthRepositoryImpl` |
| Data source interface | `<Name>DataSource` | `AuthRemoteDataSource` |
| Data source impl | `<Name>DataSourceImpl` | `AuthRemoteDataSourceImpl` |
| API model | `<Name>Model` | `UserModel` |
| Domain entity | `<Name>Entity` | `UserEntity` |
| Page widget | `<Name>Page` | `LoginPage` |
| Files | `lowercase_with_underscores` | `login_cubit.dart` |

### App structure

#### Separation of concerns
**Strongly recommend**

Each layer must only depend on layers below it:
- **Presentation** → Domain (use-cases, entities)
- **Data** → Domain (repository interfaces, entities)
- **Domain** → nothing (no Flutter/third-party imports)

#### Abstract repository classes
**Strongly recommend**

Always define an abstract repository interface in `domain/repositories/` and the concrete implementation in `data/repositories/`. This enables mocking in tests and swapping implementations per flavor.

#### Use dependency injection, not service locator in widgets
**Recommend**

Resolve dependencies through the BLoC/Cubit constructor (via injectable), not directly inside widget `build` methods.

### Testing

#### Test architectural components separately
**Strongly recommend**

- Write unit tests for every use-case, repository, and cubit.
- Mock repository interfaces (not implementations) when testing cubits.
- Use `bloc_test` for testing BLoC/Cubit state transitions.
- Write widget tests for pages using `BlocProvider` with mock cubits.

#### Use fakes/mocks for data sources and repositories
**Strongly recommend**

Use `mockito` or manual fakes. Keep tests fast by never hitting real network or disk in unit tests.