# Game Creation Platform

> **Mission:** Not to help children make games — but to help children discover that they are creators.

A desktop/tablet/mobile application that lets children (roughly **8–14 years old**) build their own games
through a guided, visual, learn-by-doing experience. No code, no jargon — just place objects, give them
skills, wire up simple logic, and play.

Built with **Flutter + Flame**.

---

## Repository layout

This is a monorepo with two halves:

| Folder | What it is |
|---|---|
| [`GCPD/`](GCPD/) | The **product design specification** — the single source of truth for the product. Vision, constitution, terminology, engine model, editor design, roadmap, and the live milestone tracker. Read `GCPD/readme.md` first. |
| [`game_creation_platform/`](game_creation_platform/) | The **Flutter application code** — the actual implementation. |

If you're new here:
- **To understand the product**, read [`GCPD/PROJECT_CONTEXT.md`](GCPD/PROJECT_CONTEXT.md) → [`GCPD/NON_NEGOTIABLES.md`](GCPD/NON_NEGOTIABLES.md) → [`GCPD/00 Foundation/Vision.md`](GCPD/00%20Foundation/Vision.md).
- **To understand the current status**, read [`GCPD/MILESTONES.md`](GCPD/MILESTONES.md).
- **To work on the code**, read [`GCPD/AGENTS.md`](GCPD/AGENTS.md) and the Quickstart below.

---

## Tech stack

- **Flutter** (stable channel) — UI framework, navigation, state, persistence
- **Flame** — 2D game engine, embedded inside the Flutter widget tree
- **Dart** (`^3.11.1`) — single language for the whole app, sound null safety
- **go_router** — declarative navigation
- **shared_preferences** + **path_provider** — local persistence and save directories
- State management: hand-rolled `ChangeNotifier` + `InheritedNotifier` (no external state framework)

Target platforms: **Desktop (Windows), Tablet, Mobile (Android/iOS).**

---

## Quickstart

### Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) stable channel (≥ 3.41)
- For Windows desktop builds: Visual Studio with the C++ workload

### Run the app

```bash
cd game_creation_platform
flutter pub get
flutter run                  # picks the default device
flutter run -d windows       # explicit Windows desktop
```

### Run tests

```bash
cd game_creation_platform
flutter test                 # all 50 unit/widget tests
flutter test test/companion_notifier_test.dart   # single file
```

### Static analysis

```bash
cd game_creation_platform
flutter analyze              # must be clean before commit
```

### Build

```bash
cd game_creation_platform
flutter build windows        # Windows desktop (.exe)
flutter build apk            # Android
flutter build ios            # iOS (requires macOS host)
```

---

## Architecture

The app is layered and feature-first. All code lives under `game_creation_platform/lib/src/`:

```
lib/
├── main.dart                     # entry point, error handlers, providers
└── src/
    ├── core/                     # infrastructure (no product logic)
    │   ├── errors/               # global error boundary, platform scaffold
    │   ├── localization/         # i18n scaffolding
    │   ├── logging/              # AppLogger (wraps logger package)
    │   ├── navigation/           # go_router config, route constants
    │   ├── settings/             # AppSettings (SharedPreferences)
    │   ├── storage/              # ProjectStorage (path_provider, .gcp files)
    │   └── theme/                # AppTheme, AppTokens (colors/spacing)
    ├── companion/                # the in-app guide character
    │   ├── companion_notifier.dart   # state: visibility, context, dialogue queue
    │   ├── companion_widget.dart     # renders the character
    │   ├── companion_speech_bubble.dart
    │   └── companion_pointer_overlay.dart
    ├── game/                     # pure data layer + engine state
    │   ├── models/               # ProjectModel, SceneModel, ObjectModel,
    │   │                         #   BrainModel, SkillModel, InformationModel, WorldModel
    │   ├── state/                # HistoryManager (undo/redo), SelectionManager
    │   └── flame_boundary_prototype.dart   # M1 risk spike (validated)
    └── features/                 # screens & feature logic
        ├── home/                 # landing screen
        ├── journey/              # Creator Journey (missions, knowledge cards)
        └── editor/               # Scene Editor (viewport, properties, library)
            ├── viewport/         # EditorGame (Flame), EditorObjectComponent
            ├── components/       # properties panel, object library drawer
            └── state/            # EditorNotifier (project edits, autosave)
```

### The Flutter/Flame boundary

The single most important architectural decision: **Flutter owns the model and UI chrome;
Flame owns canvas rendering and direct-manipulation input.** They communicate through one
shared `EditorNotifier` (a `ChangeNotifier`):

```
┌─────────────────────────┐        notifyListeners()        ┌──────────────────────┐
│      Flutter (UI)       │  ─────────────────────────────► │   EditorNotifier     │
│  - EditorScreen         │                                 │  (single source of   │
│  - properties panel     │  ◄───────────────────────────── │   truth: project,    │
│  - object library       │      addListener(_syncComponents)│   selection, history)│
└─────────────────────────┘                                 └──────────┬───────────┘
                                                                       │
                                          addListener / writes back    │
                                                                       ▼
                                                            ┌──────────────────────┐
                                                            │   Flame (canvas)     │
                                                            │  - EditorGame        │
                                                            │  - Object components │
                                                            │  - physics (play)    │
                                                            └──────────────────────┘
```

- Flutter → Flame: `EditorGame` subscribes to `EditorNotifier` and diff-syncs its components.
- Flame → data: `EditorObjectComponent` writes drags/taps back through the notifier.
- The boundary was validated up-front by `flame_boundary_prototype.dart` (an M1 risk spike).

---

## Project status

**Milestones 1–3 complete, Milestone 4 in progress** (out of 11).

The **Scene Editor** is fully interactive (place, drag, rotate, scale, duplicate, delete,
copy/paste, undo/redo, autosave, pan/zoom) and the **Playground** ships real physics
(gravity + AABB collision). The **Creator Journey** skeleton works with two seeded missions.
Milestone 5 (Skills / Brain / Information — the actual game-creation logic) is the next horizon;
its data models are built forward but no UI consumes them yet.

See [`GCPD/MILESTONES.md`](GCPD/MILESTONES.md) for the full per-milestone checklist and
[`GCPD/DEVELOPMENT_ROADMAP.md`](GCPD/DEVELOPMENT_ROADMAP.md) for the sequence and exit criteria.

---

## Continuous integration

[`.github/workflows/ci.yml`](.github/workflows/ci.yml) runs `flutter pub get` → `flutter analyze`
→ `flutter test` on every push and pull request to `main`. The build must stay green.

---

## Contributing & terminology

This project enforces a strict product vocabulary — **Object, Skill, Brain, Information, World,
Scene, Playground, Companion, Creator Journey, Mission, Puzzle, Quest.** Do not rename these in
code or docs. See [`GCPD/00 Foundation/Terminology.md`](GCPD/00%20Foundation/Terminology.md) and
[`GCPD/AGENTS.md`](GCPD/AGENTS.md) for the full contributor guide.

When in doubt about a product decision: **do not guess.** The design spec is the source of truth.
