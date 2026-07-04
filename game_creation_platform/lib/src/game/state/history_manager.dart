/// Game Creation Platform
/// HistoryManager implements the state-based Undo/Redo stack for projects.
library;

import 'package:flutter/foundation.dart';
import '../models/project_model.dart';

class HistoryManager extends ChangeNotifier {
  HistoryManager({
    required ProjectModel initialProject,
    this.maxHistory = 50,
  }) : _currentProject = initialProject;

  final int maxHistory;

  ProjectModel _currentProject;
  ProjectModel get currentProject => _currentProject;

  final List<ProjectModel> _undoStack = [];
  final List<ProjectModel> _redoStack = [];

  bool get canUndo => _undoStack.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;

  /// Pushes a new project state onto the history stack.
  /// Clears the redo stack when a new change is made.
  void executeStateChange(ProjectModel nextState) {
    // Only push if the state actually changes.
    // In V1 we can compare by ID + timestamp + modification state or complete JSON.
    if (_isSameState(_currentProject, nextState)) {
      return;
    }

    _undoStack.add(_currentProject);
    if (_undoStack.length > maxHistory) {
      _undoStack.removeAt(0);
    }
    _redoStack.clear();
    _currentProject = nextState;
    notifyListeners();
  }

  /// Reverts to the previous state on the undo stack.
  void undo() {
    if (!canUndo) return;

    final previous = _undoStack.removeLast();
    _redoStack.add(_currentProject);
    _currentProject = previous;
    notifyListeners();
  }

  /// Restores the next state on the redo stack.
  void redo() {
    if (!canRedo) return;

    final next = _redoStack.removeLast();
    _undoStack.add(_currentProject);
    _currentProject = next;
    notifyListeners();
  }

  /// Clears all history.
  void clearHistory() {
    _undoStack.clear();
    _redoStack.clear();
    notifyListeners();
  }

  bool _isSameState(ProjectModel a, ProjectModel b) {
    // Simple verification check to avoid pushing duplicate states.
    // In Dart, since maps are structurally compared or custom equals aren't defined by default,
    // toJson comparison is robust and straightforward.
    return a.toJson() == b.toJson();
  }
}
