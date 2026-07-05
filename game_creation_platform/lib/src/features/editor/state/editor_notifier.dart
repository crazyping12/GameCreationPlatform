/// Game Creation Platform
/// EditorNotifier coordinates project modifications, selection changes, and
/// history snapshots. It also manages autosave integration.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/logging/app_logger.dart';
import '../../../core/storage/project_storage.dart';
import '../../../game/models/object_model.dart';
import '../../../game/models/project_model.dart';
import '../../../game/models/scene_model.dart';
import '../../../game/models/world_model.dart';
import '../../../game/state/history_manager.dart';
import '../../../game/state/selection_manager.dart';

final _log = AppLogger.named('EditorNotifier');

enum PlaybackMode {
  edit,
  play,
}

class EditorNotifier extends ChangeNotifier {
  EditorNotifier({
    required ProjectModel project,
    SelectionManager? selectionManager,
    HistoryManager? historyManager,
  })  : _project = project,
        selectionManager = selectionManager ?? SelectionManager(),
        historyManager = historyManager ?? HistoryManager(initialProject: project) {
    
    // Set active scene to the first scene if available.
    if (_project.scenes.isNotEmpty) {
      _activeSceneId = _project.scenes.first.id;
    }

    // Bind listeners to trigger local notifications when history reverts/advances.
    this.historyManager.addListener(_onHistoryChanged);

    // Initialise autosave timer (every 10 seconds).
    _autosaveTimer = Timer.periodic(const Duration(seconds: 10), (_) => autosave());
  }

  ProjectModel _project;
  ProjectModel get project => _project;

  final SelectionManager selectionManager;
  final HistoryManager historyManager;

  String _activeSceneId = '';
  String get activeSceneId => _activeSceneId;

  Timer? _autosaveTimer;
  bool _hasUnsavedChanges = false;
  bool get hasUnsavedChanges => _hasUnsavedChanges;

  List<ObjectModel> _clipboard = [];

  bool _isDraggingObject = false;
  bool get isDraggingObject => _isDraggingObject;

  void setIsDraggingObject(bool value) {
    if (_isDraggingObject == value) return;
    _isDraggingObject = value;
    notifyListeners();
  }

  PlaybackMode _playbackMode = PlaybackMode.edit;
  PlaybackMode get playbackMode => _playbackMode;

  ProjectModel? _originalProjectSnapshot;

  void setPlaybackMode(PlaybackMode mode) {
    if (_playbackMode == mode) return;

    if (mode == PlaybackMode.play) {
      // 1. Auto-save current editor state
      save();
      // 2. Take a snapshot of the current state
      _originalProjectSnapshot = _project.copyWith(
        scenes: _project.scenes.map((s) => s.copyWith(
          objects: s.objects.map((o) => o.copyWith()).toList(),
        )).toList(),
      );
    } else {
      // Restore state on Stop
      if (_originalProjectSnapshot != null) {
        _project = _originalProjectSnapshot!;
        _originalProjectSnapshot = null;
        _hasUnsavedChanges = false;
      }
    }

    _playbackMode = mode;
    notifyListeners();
  }

  void restartPlayback() {
    if (_playbackMode != PlaybackMode.play) return;
    if (_originalProjectSnapshot != null) {
      _project = _originalProjectSnapshot!.copyWith(
        scenes: _originalProjectSnapshot!.scenes.map((s) => s.copyWith(
          objects: s.objects.map((o) => o.copyWith()).toList(),
        )).toList(),
      );
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _autosaveTimer?.cancel();
    historyManager.removeListener(_onHistoryChanged);
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Getters
  // ---------------------------------------------------------------------------

  SceneModel? get activeScene {
    if (_activeSceneId.isEmpty) return null;
    return _project.scenes.firstWhere(
      (s) => s.id == _activeSceneId,
      orElse: () => _project.scenes.first,
    );
  }

  WorldModel? get activeWorld {
    final scene = activeScene;
    if (scene == null) return null;
    return _project.worlds.firstWhere(
      (w) => w.id == scene.worldId,
      orElse: () => _project.worlds.first,
    );
  }

  // ---------------------------------------------------------------------------
  // Project Modification Actions
  // ---------------------------------------------------------------------------

  void changeActiveScene(String sceneId) {
    if (_activeSceneId == sceneId) return;
    _activeSceneId = sceneId;
    selectionManager.clearSelection();
    notifyListeners();
  }

  /// Adds a new object to the active scene.
  void addObject(ObjectModel object) {
    final scene = activeScene;
    if (scene == null) return;

    final updatedScene = scene.copyWith(
      objects: [...scene.objects, object],
    );

    _updateSceneInProject(updatedScene);
  }

  /// Modifies transform properties of a specific object.
  /// If [isTemporary] is true, we notify listeners but DO NOT write a history state.
  /// Used during interactive dragging. Pushed on drag release.
  void updateObjectTransform(
    String objectId, {
    double? x,
    double? y,
    double? rotation,
    double? scaleX,
    double? scaleY,
    int? layer,
    String? name,
    bool isTemporary = false,
  }) {
    final scene = activeScene;
    if (scene == null) return;

    final updatedObjects = scene.objects.map((obj) {
      if (obj.id != objectId) return obj;
      return obj.copyWith(
        positionX: x,
        positionY: y,
        rotation: rotation,
        scaleX: scaleX,
        scaleY: scaleY,
        layer: layer,
        name: name,
      );
    }).toList();

    final updatedScene = scene.copyWith(objects: updatedObjects);

    if (isTemporary) {
      // Just update local project reference and notify local widgets.
      _project = _project.copyWith(
        scenes: _project.scenes.map((s) => s.id == scene.id ? updatedScene : s).toList(),
      );
      notifyListeners();
    } else {
      _updateSceneInProject(updatedScene);
    }
  }

  /// Deletes all currently selected objects.
  void deleteSelected() {
    final scene = activeScene;
    if (scene == null) return;

    final selected = selectionManager.selectedObjectIds;
    if (selected.isEmpty) return;

    final updatedObjects =
        scene.objects.where((obj) => !selected.contains(obj.id)).toList();
    final updatedScene = scene.copyWith(objects: updatedObjects);

    selectionManager.clearSelection();
    _updateSceneInProject(updatedScene);
  }

  /// Duplicates all currently selected objects.
  void duplicateSelected() {
    final scene = activeScene;
    if (scene == null) return;

    final selected = selectionManager.selectedObjectIds;
    if (selected.isEmpty) return;

    final List<ObjectModel> duplicates = [];
    for (final id in selected) {
      final original = scene.objects.firstWhere((o) => o.id == id);
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final duplicate = original.copyWith(
        id: '${original.id}_dup_$timestamp',
        name: '${original.name} (Copy)',
        positionX: original.positionX + 24.0, // offset slightly
        positionY: original.positionY + 24.0,
      );
      duplicates.add(duplicate);
    }

    final updatedScene = scene.copyWith(
      objects: [...scene.objects, ...duplicates],
    );

    _updateSceneInProject(updatedScene);

    // Select the newly duplicated items
    selectionManager.selectMultiple(duplicates.map((d) => d.id));
  }

  /// Copies selected objects to clipboard.
  void copySelected() {
    final scene = activeScene;
    if (scene == null) return;

    final selected = selectionManager.selectedObjectIds;
    if (selected.isEmpty) return;

    _clipboard = scene.objects
        .where((obj) => selected.contains(obj.id))
        .map((obj) => obj.copyWith())
        .toList();
  }

  /// Pastes objects from clipboard into the scene.
  void paste() {
    final scene = activeScene;
    if (scene == null || _clipboard.isEmpty) return;

    final List<ObjectModel> pasted = [];
    for (final item in _clipboard) {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final copy = item.copyWith(
        id: '${item.id}_paste_$timestamp',
        positionX: item.positionX + 16.0,
        positionY: item.positionY + 16.0,
      );
      pasted.add(copy);
    }

    final updatedScene = scene.copyWith(
      objects: [...scene.objects, ...pasted],
    );

    _updateSceneInProject(updatedScene);
    selectionManager.selectMultiple(pasted.map((p) => p.id));
  }

  // ---------------------------------------------------------------------------
  // Internal Helpers
  // ---------------------------------------------------------------------------

  void _updateSceneInProject(SceneModel updatedScene) {
    final updatedScenes = _project.scenes.map((s) {
      return s.id == updatedScene.id ? updatedScene : s;
    }).toList();

    final updatedProject = _project.copyWith(
      scenes: updatedScenes,
      updatedAt: DateTime.now(),
    );

    // Push state onto Undo/Redo manager.
    historyManager.executeStateChange(updatedProject);
    _project = updatedProject;
    _hasUnsavedChanges = true;
    notifyListeners();
  }

  void _onHistoryChanged() {
    // Sync current project representation with the history manager's current state.
    if (_project.toJson() != historyManager.currentProject.toJson()) {
      _project = historyManager.currentProject;
      _hasUnsavedChanges = true;
      notifyListeners();
    }
  }

  // ---------------------------------------------------------------------------
  // Serialization & Autosave
  // ---------------------------------------------------------------------------

  Future<void> save() async {
    try {
      final file = ProjectStorage.instance.projectFile(_project.id);
      await file.writeAsString(_project.toJson());
      _hasUnsavedChanges = false;
      _log.i('Project saved successfully: ${_project.name}');
      notifyListeners();
    } catch (e, st) {
      _log.e('Failed to save project', error: e, stackTrace: st);
    }
  }

  Future<void> autosave() async {
    if (!_hasUnsavedChanges) return;
    _log.d('Autosaving project...');
    await save();
  }
}
