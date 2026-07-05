# game_creation_platform

The Flutter + Flame application for the **Game Creation Platform**.

> ℹ️ The canonical project README lives at the **repository root** — see [`../README.md`](../README.md).
> This file is a short pointer for working inside this folder specifically.

## What's here

This folder contains the implementation. The product design spec lives in the
sibling [`../GCPD/`](../GCPD/) folder.

```
lib/            Dart source (entry point: lib/main.dart)
test/           Unit & widget tests (50 tests across 10 files)
assets/         Bundled fonts (Nunito) and images
android/        Android platform host
ios/            iOS platform host
windows/        Windows desktop platform host
pubspec.yaml    Dependencies and Flutter config
analysis_options.yaml   Strict lint configuration
```

## Commands

Run from inside this folder:

```bash
flutter pub get          # install dependencies
flutter run              # run the app (default device)
flutter run -d windows   # run on Windows desktop
flutter test             # run all tests
flutter analyze          # static analysis (must be clean)
flutter build windows    # build a release .exe
```

## Before you commit

1. `flutter analyze` is clean (no errors, no warnings).
2. `flutter test` passes.
3. You have followed the terminology rules in [`../GCPD/AGENTS.md`](../GCPD/AGENTS.md).
4. New code has `///` dartdoc on public APIs.
