/// Game Creation Platform
/// Companion state model — tracks visibility, current context, and
/// pending dialogue entries.
///
/// This is the core data model for the Companion. The full dialogue content
/// and guidance flows are populated in Milestone 4 and completed in Milestone 9.
library;

import 'package:flutter/widgets.dart';

// ---------------------------------------------------------------------------
// Companion visibility state
// ---------------------------------------------------------------------------

/// Whether the Companion is currently visible and in what form.
enum CompanionVisibility {
  /// Fully visible — character and speech bubble displayed.
  visible,

  /// Minimised to a small icon — can be tapped to restore.
  minimised,

  /// Hidden entirely (advanced creators who have dismissed the Companion).
  hidden,
}

// ---------------------------------------------------------------------------
// Dialogue entry
// ---------------------------------------------------------------------------

/// A single piece of Companion dialogue.
class CompanionDialogueEntry {
  const CompanionDialogueEntry({
    required this.id,
    required this.text,
    this.emotion = CompanionEmotion.neutral,
    this.pointAtKey,
    this.autoDismissAfter,
  });

  /// Unique identifier for this dialogue entry.
  final String id;

  /// The text the Companion speaks.
  final String text;

  /// The Companion's emotional expression while speaking.
  final CompanionEmotion emotion;

  /// If set, the Companion pointer will highlight the widget with this key.
  final GlobalKey? pointAtKey;

  /// If set, the dialogue auto-dismisses after this duration.
  final Duration? autoDismissAfter;
}

// ---------------------------------------------------------------------------
// Companion emotion
// ---------------------------------------------------------------------------

enum CompanionEmotion {
  neutral,
  happy,
  excited,
  thinking,
  encouraging,
  celebrating,
  curious,
}

// ---------------------------------------------------------------------------
// Context registration
// ---------------------------------------------------------------------------

/// Identifies the current screen/context the Companion is aware of.
///
/// Screens register their context when mounted so the Companion can
/// provide relevant guidance. Expanded in Milestone 9.
enum CompanionContext {
  none,
  home,
  journey,
  editor,
  playground,
  collections,
  settings,
}

// ---------------------------------------------------------------------------
// CompanionNotifier — ChangeNotifier for the Companion state
// ---------------------------------------------------------------------------

/// The single source of truth for Companion state.
///
/// Provided to the widget tree via [CompanionProvider].
class CompanionNotifier extends ChangeNotifier {
  CompanionNotifier();

  // Visibility
  CompanionVisibility _visibility = CompanionVisibility.visible;
  CompanionVisibility get visibility => _visibility;

  void setVisibility(CompanionVisibility visibility) {
    if (_visibility == visibility) return;
    _visibility = visibility;
    notifyListeners();
  }

  // Current screen context
  CompanionContext _context = CompanionContext.none;
  CompanionContext get context => _context;

  void registerContext(CompanionContext ctx) {
    if (_context == ctx) return;
    _context = ctx;
    _clearDialogue();
    notifyListeners();
  }

  // Dialogue queue
  final List<CompanionDialogueEntry> _dialogueQueue = [];
  List<CompanionDialogueEntry> get dialogueQueue =>
      List.unmodifiable(_dialogueQueue);

  CompanionDialogueEntry? get currentDialogue =>
      _dialogueQueue.isEmpty ? null : _dialogueQueue.first;

  /// Adds a dialogue entry to the queue.
  void enqueue(CompanionDialogueEntry entry) {
    _dialogueQueue.add(entry);
    notifyListeners();
  }

  /// Dismisses the current dialogue entry and advances the queue.
  void dismissCurrent() {
    if (_dialogueQueue.isEmpty) return;
    _dialogueQueue.removeAt(0);
    notifyListeners();
  }

  /// Clears all pending dialogue.
  void _clearDialogue() {
    _dialogueQueue.clear();
  }

  // Emotion
  CompanionEmotion get currentEmotion =>
      currentDialogue?.emotion ?? CompanionEmotion.neutral;

  // Pointer target
  GlobalKey? get pointerTarget => currentDialogue?.pointAtKey;
}
