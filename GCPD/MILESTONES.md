# Milestone Status

Version: 1.0

---

# Purpose

This is the **live progress tracker** for Version 1 of the Game Creation Platform.

Each milestone has a Definition-of-Done checklist derived from the
[Development Roadmap](DEVELOPMENT_ROADMAP.md). Items are marked
`[x]` when verified, `[ ]` when pending.

Refer to `DEVELOPMENT_ROADMAP.md` for the full description of each milestone's
objective, deliverables, and exit criteria.

---

# Current Status

**Milestones 1–3 are complete. Milestone 4 is in progress.**

Milestone 5 (Game Logic) is the next major feature horizon. The data models
for Brain, Skills, and Information are built forward, but no UI consumes them yet.

---

# Milestone 1 — Foundation + Companion Scaffolding

**Status:** ✅ Complete

- [x] Flutter project structure created
- [x] Flame integration (`flame ^1.24.0`)
- [x] Flutter / Flame rendering boundary prototype (`flame_boundary_prototype.dart`)
- [x] Navigation (go_router, flat route tree)
- [x] Theme system (`AppTheme.dark`, `AppTokens`)
- [x] Settings infrastructure (`AppSettings`, SharedPreferences)
- [x] Localization foundation (architecture in place; V1 single language)
- [x] Asset loading (Nunito fonts bundled)
- [x] Save directory management (`ProjectStorage`, path_provider)
- [x] Logging (`AppLogger` wrapping `logger` package)
- [x] Error handling (`installErrorHandlers`, `AppErrorBoundary`)
- [x] Companion scaffolding:
  - [x] Companion rendering layer (`CompanionWidget`)
  - [x] Dialogue system skeleton (`CompanionNotifier` FIFO queue)
  - [x] Speech bubble component (`CompanionSpeechBubble`)
  - [x] Pointer system skeleton (`CompanionPointerOverlay`)
  - [x] Context awareness hooks (`CompanionContext` enum)
  - [x] Companion visibility state (`CompanionVisibility`)

**Exit criteria verified:** App launches, Companion renders, Flame `GameWidget`
embeds in Flutter layout, navigation works.

---

# Milestone 2 — Core Engine

**Status:** ✅ Complete

- [x] Project model (`ProjectModel`)
- [x] Scene model (`SceneModel`)
- [x] Object model (`ObjectModel`)
- [x] Component architecture (skills, brain, information composed into objects)
- [x] Asset references (emoji-based sprite refs)
- [x] Serialization (`toJson` / `fromJson` on all models, round-trip tested)
- [x] Object selection (`SelectionManager`)
- [x] Object transforms (position, rotation, scale, layer)
- [x] Undo / Redo foundation (`HistoryManager`, Memento pattern, 50-snapshot cap)

**Exit criteria verified:** Full `ProjectModel` graph (World → Scene → Object →
Brain → Events/Conditions/Actions) serializes and deserializes without data
loss. HistoryManager undo/redo cycle tested.

---

# Milestone 3 — Scene Editor

**Status:** ✅ Complete

- [x] Scene viewport (`EditorGame` — Flame canvas embedded in Flutter)
- [x] Camera controls (pan-to-scroll, pinch/wheel zoom, clamped 0.2–4.0)
- [x] Object placement (from Object Library drawer, drag-to-canvas)
- [x] Selection (tap-to-select, visual highlight)
- [x] Move (drag objects with live transform preview)
- [x] Rotate (via properties panel slider)
- [x] Scale (via properties panel slider)
- [x] Duplicate (toolbar button, offset clone)
- [x] Delete (toolbar button, keyboard shortcut)
- [x] Copy / Paste (clipboard via `EditorNotifier`)
- [x] Layer ordering (visual layering via draw order)
- [x] Autosave (10-second periodic timer in `EditorNotifier`)
- [x] Undo / Redo validation against all editor actions (wired and tested)

**Exit criteria verified:** Full CRUD (add/drag/duplicate/copy/paste/delete),
undo/redo, autosave all functional. Companion remains stable.

---

# Milestone 4 — Playground + Journey Skeleton

**Status:** 🟡 In Progress (~70%)

### Playground

- [x] Play mode (toggles `PlaybackMode.play`, enables physics)
- [x] Stop mode (restores objects from pre-play snapshot)
- [x] Quick restart (stop + immediate play)
- [x] Live testing (keyboard movement/jump, gravity, AABB collision)
- [x] Fast transitions between Edit and Play (inline toggle, no route change)
- [ ] Physics quality validation (edge cases, multi-object stacking)

### Creator Journey Skeleton

- [x] Journey home screen (`JourneyScreen`)
- [x] One complete Chapter (Chapter 1 seeded)
- [x] Two complete Missions (`m1_place_hero`, `m2_play_test`)
- [x] Knowledge Card display (`KnowledgeCardModal` on mission completion)
- [x] Mission completion detection (hero-placed → m1, playback-toggled → m2)
- [x] Basic unlock trigger (completing a mission unlocks the next)
- [ ] Richer mission content (currently only two trivially-simple missions)

### Companion Activation

- [x] Companion welcomes the creator (m1 intro dialogue on editor entry)
- [x] Companion introduces the first Mission (contextual enqueue)
- [ ] Companion reacts to mission completion (celebration) — partially done
- [x] Companion pointer system active (points to Object Library button)

**Exit criteria remaining:** Companion celebration on completion needs work.
Playground transitions functional but physics edge cases untested.

---

# Milestone 5 — Game Logic + Minimum Viable Content

**Status:** ⬜ Not Started

### Game Logic

- [ ] Skills system (runtime behavior attached to objects)
- [ ] Brain system (visual logic editor UI — Event/Condition/Action builder)
- [ ] Information editor UI (variable creation and binding)
- [ ] Events runtime (gameStart, objectClicked, objectTouched)
- [ ] Conditions runtime (comparison evaluator)
- [ ] Actions runtime (jump, move, changeInformation, playSound)

**Note:** Data models for all of the above are already built forward
(`BrainModel`, `SkillModel`, `InformationModel`). The work here is the
runtime execution engine and the visual editor UI.

### Minimum Viable Content

- [ ] 2 Characters
- [ ] 2 Worlds
- [ ] Core Skills (Jump, Move, Follow, Collect)
- [ ] 3 Templates
- [ ] Missions and Puzzles for one complete Chapter

---

# Milestone 6 — Full Creator Journey

**Status:** ⬜ Not Started

- [ ] All Chapters
- [ ] All Missions
- [ ] All Puzzles
- [ ] Optional Quests
- [ ] Complete Knowledge Card collection
- [ ] Full progress tracking
- [ ] Complete unlock system

---

# Milestone 7 — Playtesting

**Status:** ⬜ Not Started

- [ ] Playtesting sessions with creators aged 8–14
- [ ] Observation of full creator loop
- [ ] Friction and confusion identification
- [ ] Fixes applied based on findings

---

# Milestone 8 — Progression

**Status:** ⬜ Not Started

- [ ] Creator Level
- [ ] Experience (XP)
- [ ] Unlocks tied to Journey completion
- [ ] Collections screen
- [ ] Creator Titles
- [ ] Achievement system

---

# Milestone 9 — Full Companion

**Status:** ⬜ Not Started

- [ ] Full dialogue across all Journey chapters
- [ ] Context-aware hints throughout the editor
- [ ] Celebration moments tied to progression
- [ ] Guidance flow across all Missions
- [ ] Companion activity decreasing at higher levels
- [ ] Complete pointer system

---

# Milestone 10 — Full Official Content

**Status:** ⬜ Not Started

- [ ] Full Character library
- [ ] Full World library
- [ ] Complete Skills collection
- [ ] Complete Template library
- [ ] All planned Missions and Puzzles

---

# Milestone 11 — Polish

**Status:** ⬜ Not Started

- [ ] Interface animations
- [ ] Ambient audio
- [ ] Sound effects
- [ ] Companion voice
- [ ] Performance (Desktop, Tablet, Mobile)
- [ ] Accessibility improvements
- [ ] UI polish
- [ ] Bug fixes

---

# Version 1 Release Criteria

Version 1 is complete when a new creator can:

1. [x] Launch the application.
2. [x] Be welcomed by the Companion.
3. [x] Begin the Creator Journey.
4. [ ] Learn through guided Missions.
5. [ ] Unlock new knowledge and tools.
6. [ ] Build a playable game independently.
7. [ ] Test the game in the Playground.
8. [x] Save the project reliably.
9. [ ] Return and continue creating without guidance.
