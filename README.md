## Bash autocomplete for make

If you use the Bash terminal in VS Code, you can enable autocomplete for this project's `make` commands.

Run this in the project root:

```bash
source scripts/make-completion.bash
```

After that, typing `make ` and pressing `Tab` will suggest available targets such as `install`, `get`, `feature`, `run`.

It also supports:

```bash
make run <Tab>
```

which will suggest:

```bash
dev prod stag
```

To load it automatically every time you open Bash in this project, add this line to your Bash profile:

```bash
source /e/Flutter/flution_ai/scripts/make-completion.bash
```
# 🚀 Flutter BLoC Clean Architecture Base

A production-ready Flutter project template following **Clean Architecture** with **BLoC** state management.

---

## 📁 Project Structure

```
lib/
├── core/                          # Shared core modules
│   ├── constants/                 # App-wide constants & strings
│   ├── di/                        # Dependency injection (GetIt + Injectable)
│   ├── errors/                    # Failures & Exceptions
│   ├── network/                   # Dio API client & network info
│   ├── router/                    # GoRouter navigation
│   ├── theme/                     # Light & dark themes
│   ├── utils/                     # UseCase base, BLoC observer
│   └── widgets/                   # Shared UI widgets
│
└── features/                      # Feature modules
    └── auth/                      # Example: Auth feature
        ├── data/
        │   ├── datasources/       # Remote & local data sources
        │   ├── models/            # JSON models (with .g.dart)
        │   └── repositories/      # Repository implementations
        ├── domain/
        │   ├── entities/          # Pure Dart entities
        │   ├── repositories/      # Abstract repository contracts
        │   └── usecases/          # Business logic use cases
        └── presentation/
            ├── bloc/              # BLoC (events, states, bloc)
            ├── pages/             # Full screen pages
            └── widgets/           # Feature-specific widgets
```

---

## 🏛️ Architecture Layers

```
Presentation  →  Domain  ←  Data
(BLoC/UI)        (Entities,    (Models,
                  UseCases,     Repositories,
                  Repositories) DataSources)
```

**Rules:**
- `Presentation` depends on `Domain` (via UseCases)
- `Data` depends on `Domain` (implements Repository interfaces)
- `Domain` has **zero** external dependencies

---

## 📦 Key Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management |
| `get_it` + `injectable` | Dependency injection |
| `go_router` | Navigation |
| `dio` | HTTP client |
| `dartz` | Functional programming (Either) |
| `equatable` | Value equality |
| `shared_preferences` | Local storage |
| `flutter_secure_storage` | Secure token storage |

---

## 🚦 Getting Started

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate code (DI, JSON, etc.)
make gen

# 3. Run the app
flutter run

# 4. Run tests
make test
```

---

## ➕ Adding a New Feature

1. Create folder: `lib/features/<feature_name>/`
2. Add **Domain** layer:
   - `domain/entities/` → Pure Dart classes with Equatable
   - `domain/repositories/` → Abstract interface
   - `domain/usecases/` → One class per use case
3. Add **Data** layer:
   - `data/models/` → Add `@JsonSerializable()`, run `make gen`
   - `data/datasources/` → Remote + Local, annotate with `@LazySingleton`
   - `data/repositories/` → Implement interface, annotate with `@LazySingleton(as: ...)`
4. Add **Presentation** layer:
   - `presentation/bloc/` → Events, States, BLoC (annotate with `@injectable`)
   - `presentation/pages/` → Stateless/Stateful widgets
5. Register route in `core/router/app_router.dart`
6. Run `make gen` to regenerate DI

---

## 🧪 Testing Strategy

```
test/
└── features/
    └── auth/
        ├── data/           # Repository & DataSource tests
        ├── domain/         # UseCase tests
        └── presentation/   # BLoC tests (bloc_test)
```

Use `mockito` + `@GenerateMocks([...])`, then run `make gen`.

---

## 🔧 Code Generation

```bash
make gen      # Run once
make watch    # Watch mode during development
```

Generated files (do NOT edit manually):
- `*.g.dart` — JSON serialization
- `injection.config.dart` — DI wiring
