/// Game Creation Platform
/// EditorScreen provides the primary workspace for editing scenes.
library;

import 'package:flame/game.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../companion/companion_notifier.dart';
import '../../companion/companion_provider.dart';
import '../../core/errors/platform_scaffold.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/storage/project_storage.dart';
import '../../game/models/project_model.dart';
import '../../game/models/scene_model.dart';
import '../../game/models/world_model.dart';
import '../../game/models/object_model.dart';
import '../../game/models/brain_model.dart';
import '../../features/journey/state/journey_notifier.dart';
import '../../features/journey/state/journey_provider.dart';
import '../../features/journey/components/knowledge_card_modal.dart';
import 'state/editor_notifier.dart';
import 'viewport/editor_game.dart';
import 'viewport/editor_object_component.dart';
import 'components/object_library_drawer.dart';
import 'components/context_properties_panel.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({
    required this.projectId,
    super.key,
  });

  final String projectId;

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  EditorNotifier? _notifier;
  EditorGame? _game;
  bool _isLoading = true;

  final GlobalKey _toolbarKey = GlobalKey();
  final GlobalKey _playKey = GlobalKey();

  MissionModel? _unlockedCard;
  bool _missionCompletedTriggered = false;

  @override
  void initState() {
    super.initState();
    _loadProject();
  }

  @override
  void dispose() {
    _notifier?.removeListener(_onNotifierChanged);
    super.dispose();
  }

  Future<void> _loadProject() async {
    try {
      final file = ProjectStorage.instance.projectFile(widget.projectId);
      ProjectModel project;

      if (await file.exists()) {
        final content = await file.readAsString();
        project = ProjectModel.fromJson(content);
      } else {
        // Create a default project layout if the file is not found.
        final now = DateTime.now();
        project = ProjectModel(
          id: widget.projectId,
          name: widget.projectId.contains('m1_place_hero')
              ? 'Mission 1: Placing the Hero'
              : (widget.projectId.contains('m2_play_test')
                  ? 'Mission 2: Let\'s Play!'
                  : 'My Sandbox Game'),
          thumbnail: '',
          createdAt: now,
          updatedAt: now,
          version: '1.0.0',
          creator: 'Creator',
          worlds: [
            const WorldModel(
              id: 'w_forest',
              name: 'Forest World',
              background: 'forest.png',
              skyColor: '#1A1C29',
              gravity: 9.8,
            ),
          ],
          scenes: [
            const SceneModel(
              id: 'sc_level1',
              name: 'Level 1',
              worldId: 'w_forest',
              objects: [],
              sharedInformation: [],
            ),
          ],
          skills: [],
        );
        // Persist it immediately so subsequent loads succeed.
        await file.writeAsString(project.toJson());
      }

      // Pre-fill Objects for Mission 2 sandbox so users can immediately hit Play
      if (widget.projectId.contains('m2_play_test')) {
        final scene = project.scenes.first;
        if (scene.objects.isEmpty) {
          final platformObj = ObjectModel(
            id: 'obj_platform_seed',
            name: 'Brick Floor',
            positionX: 0.0,
            positionY: 100.0,
            rotation: 0.0,
            scaleX: 5.0,
            scaleY: 1.0,
            visible: true,
            layer: 1,
            type: 'platform',
            assetReference: '🧱',
            skills: const [],
            brain: const BrainModel(events: []),
            information: const [],
          );
          final characterObj = ObjectModel(
            id: 'obj_character_seed',
            name: 'Hero Fox',
            positionX: 0.0,
            positionY: -50.0,
            rotation: 0.0,
            scaleX: 1.0,
            scaleY: 1.0,
            visible: true,
            layer: 2,
            type: 'character',
            assetReference: '🦊',
            skills: const [],
            brain: const BrainModel(events: []),
            information: const [],
          );
          project = project.copyWith(
            scenes: [
              scene.copyWith(
                objects: [platformObj, characterObj],
              ),
            ],
          );
        }
      }

      if (!mounted) return;

      setState(() {
        final notifierInstance = EditorNotifier(project: project);
        _notifier = notifierInstance;
        _game = EditorGame(notifier: notifierInstance);
        _isLoading = false;
      });

      _notifier!.addListener(_onNotifierChanged);

      // ── Enqueue companion guidance SYNCHRONOUSLY here ───────────────
      // This runs in the async continuation (between frames) BEFORE
      // PlatformScaffold mounts. We pre-set the companion context to
      // 'editor' so that when PlatformScaffold.didChangeDependencies
      // later calls registerContext(editor), it early-returns (context
      // is already editor) and does NOT clear our dialogue queue.
      _enqueueMissionGuidance();
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// Enqueue introductory companion guidance for the active mission.
  ///
  /// Called synchronously after setState in _loadProject — runs between
  /// frames before PlatformScaffold mounts, so there is no race condition
  /// with registerContext's _clearDialogue.
  void _enqueueMissionGuidance() {
    final companion = CompanionProvider.read(context);
    // Set context to editor FIRST. This clears any stale dialogue from
    // a previous screen (e.g. journey). Since queue is empty at this point,
    // _clearDialogue is a no-op.
    companion.registerContext(CompanionContext.editor);

    // Now enqueue — the queue is clean, and the context is already 'editor'.
    // When PlatformScaffold mounts and its didChangeDependencies fires,
    // registerContext(editor) will see context == editor and return early,
    // so this dialogue survives.
    if (widget.projectId.contains('m1_place_hero')) {
      companion.enqueue(CompanionDialogueEntry(
        id: 'm1_intro',
        text: "Welcome, Creator! 👋 Let's place our hero Fox onto the canvas. First, tap the 🎯 category button on the left toolbar to open the Object Library!",
        emotion: CompanionEmotion.curious,
        pointAtKey: _toolbarKey,
      ));
    } else if (widget.projectId.contains('m2_play_test')) {
      companion.enqueue(CompanionDialogueEntry(
        id: 'm2_intro',
        text: "Great work! 🎉 Your scene is set up. Now let's test it — hit the ▶ Play button in the top bar to jump into the Playground!",
        emotion: CompanionEmotion.thinking,
        pointAtKey: _playKey,
      ));
    }
  }

  void _onNotifierChanged() {
    if (_missionCompletedTriggered) return;

    if (widget.projectId.contains('m1_place_hero')) {
      final hasFox = _notifier?.activeScene?.objects
          .any((o) => o.assetReference == '🦊') ?? false;
      if (hasFox) {
        setState(() {
          _missionCompletedTriggered = true;
        });
        _completeActiveMission('m1_place_hero');
      }
    } else if (widget.projectId.contains('m2_play_test')) {
      if (_notifier?.playbackMode == PlaybackMode.play) {
        setState(() {
          _missionCompletedTriggered = true;
        });
        _completeActiveMission('m2_play_test');
      }
    }
  }

  Future<void> _completeActiveMission(String id) async {
    final journeyNotifier = JourneyProvider.read(context);
    final companion = CompanionProvider.read(context);
    final completed = await journeyNotifier.completeMission(id);

    if (completed != null && mounted) {
      companion.registerContext(CompanionContext.editor);

      if (id == 'm1_place_hero') {
        companion.enqueue(CompanionDialogueEntry(
          id: 'm1_complete',
          text: "Wow! You placed Fox! He is ready for adventures! Let's examine what we unlocked.",
          emotion: CompanionEmotion.celebrating,
        ));
      } else if (id == 'm2_play_test') {
        companion.enqueue(CompanionDialogueEntry(
          id: 'm2_complete',
          text: "Excellent! Fox can jump and move in the Playground. You've completed Chapter 1!",
          emotion: CompanionEmotion.excited,
        ));
      }

      setState(() {
        _unlockedCard = completed;
      });
    }
  }

  bool _isLibraryOpen = false;

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final notifier = _notifier;
    if (notifier == null) {
      return const Scaffold(
        body: Center(
          child: Text('Failed to load project.'),
        ),
      );
    }

    return ListenableBuilder(
      listenable: notifier,
      builder: (context, _) {
        final isEditMode = notifier.playbackMode == PlaybackMode.edit;

        return PlatformScaffold(
          companionContext: CompanionContext.editor,
          child: Stack(
            children: [
              Column(
                children: [
                  // ── Header / Top Navigation Bar ─────────────────────────────────
                  _EditorHeader(
                    notifier: notifier,
                    playButtonKey: _playKey,
                  ),

                  // ── Main Workspace split layout ──────────────────────────────
                  Expanded(
                    child: Row(
                      children: [
                        // Left Toolbar bar
                        if (isEditMode)
                          _EditorToolbar(
                            libraryButtonKey: _toolbarKey,
                            isLibraryOpen: _isLibraryOpen,
                            onToggleLibrary: () {
                              setState(() {
                                _isLibraryOpen = !_isLibraryOpen;
                              });
                            },
                          ),

                        // Center Canvas area
                        Expanded(
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Builder(
                                  builder: (canvasContext) {
                                    return Listener(
                                      onPointerDown: (event) {
                                        if (notifier.playbackMode == PlaybackMode.play) return;
                                        final renderBox = canvasContext.findRenderObject() as RenderBox?;
                                        if (renderBox == null) return;
                                        final localPoint = renderBox.globalToLocal(event.position);
                                        final sizeVec = Vector2(renderBox.size.width, renderBox.size.height);
                                        
                                        final zoom = _game!.camera.viewfinder.zoom;
                                        final camPos = _game!.camera.viewfinder.position;
                                        
                                        final worldPoint = camPos + (Vector2(localPoint.dx, localPoint.dy) - sizeVec / 2) / zoom;
                                        
                                        final tappedObj = _game!.world.children
                                            .whereType<EditorObjectComponent>()
                                            .any((c) => c.containsPoint(worldPoint));
                                            
                                        if (!tappedObj) {
                                          notifier.selectionManager.clearSelection();
                                        }
                                      },
                                      onPointerMove: (pointerMoveEvent) {
                                        if (notifier.playbackMode == PlaybackMode.play) return;
                                        // Pan only if we are NOT dragging an object.
                                        if (!notifier.isDraggingObject) {
                                          _game!.camera.viewfinder.position -= Vector2(
                                                pointerMoveEvent.delta.dx,
                                                pointerMoveEvent.delta.dy,
                                              ) /
                                              _game!.camera.viewfinder.zoom;
                                        }
                                      },
                                      onPointerSignal: (pointerSignal) {
                                        if (notifier.playbackMode == PlaybackMode.play) return;
                                        if (pointerSignal is PointerScrollEvent) {
                                          final scrollDelta = pointerSignal.scrollDelta.dy;
                                          final zoomFactor = scrollDelta > 0 ? 0.95 : 1.05;
                                          _game!.camera.viewfinder.zoom =
                                              (_game!.camera.viewfinder.zoom * zoomFactor)
                                                  .clamp(0.2, 4.0);
                                        }
                                      },
                                      child: GameWidget(
                                        game: _game!,
                                      ),
                                    );
                                  }
                                ),
                              ),
                              // Library Drawer overlay
                              if (_isLibraryOpen && isEditMode)
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: ObjectLibraryDrawer(
                                    notifier: notifier,
                                    targetPosition: _game?.camera.viewfinder.position,
                                    onClose: () {
                                      setState(() {
                                        _isLibraryOpen = false;
                                      });
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),

                        // Right Properties inspector panel
                        if (isEditMode)
                          ContextPropertiesPanel(notifier: notifier),
                      ],
                    ),
                  ),
                ],
              ),
              if (_unlockedCard != null)
                Positioned.fill(
                  child: KnowledgeCardModal(
                    title: _unlockedCard!.knowledgeCardTitle,
                    content: _unlockedCard!.knowledgeCardContent,
                    emoji: _unlockedCard!.knowledgeCardEmoji,
                    onDismiss: () {
                      setState(() {
                        _unlockedCard = null;
                      });
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Header layout
// ---------------------------------------------------------------------------

class _EditorHeader extends StatelessWidget {
  const _EditorHeader({
    required this.notifier,
    this.playButtonKey,
  });

  final EditorNotifier notifier;
  final Key? playButtonKey;

  @override
  Widget build(BuildContext context) {
    final isEditMode = notifier.playbackMode == PlaybackMode.edit;

    return Container(
      height: 56,
      decoration: const BoxDecoration(
        color: kColorBackground,
        border: Border(bottom: BorderSide(color: kColorBorder)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: kSpaceMD),
      child: Row(
        children: [
          // Home navigate button
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                if (notifier.project.id.contains('journey_project')) {
                  context.go('/journey');
                } else {
                  context.go('/');
                }
              }
            },
          ),
          const SizedBox(width: kSpaceSM),
          // Project name and status
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                notifier.project.name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: kColorTextPrimary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: notifier.hasUnsavedChanges ? kColorWarning : kColorSuccess,
                    ),
                  ),
                  const SizedBox(width: kSpaceXS),
                  Text(
                    notifier.hasUnsavedChanges ? 'Unsaved Changes' : 'All Changes Saved',
                    style: const TextStyle(fontSize: 10, color: kColorTextMuted),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          // Render different toolbar actions based on playback state
          if (isEditMode) ...[
            // Undo / Redo triggers
            IconButton(
              icon: const Icon(Icons.undo_rounded),
              onPressed: notifier.historyManager.canUndo ? () => notifier.historyManager.undo() : null,
            ),
            IconButton(
              icon: const Icon(Icons.redo_rounded),
              onPressed: notifier.historyManager.canRedo ? () => notifier.historyManager.redo() : null,
            ),
            const SizedBox(width: kSpaceMD),
            // Play Mode trigger
            ElevatedButton.icon(
              key: playButtonKey,
              icon: const Icon(Icons.play_arrow_rounded, size: 18),
              label: const Text('Play'),
              style: ElevatedButton.styleFrom(
                backgroundColor: kColorPrimary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: kSpaceMD,
                  vertical: kSpaceSM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kRadiusMD),
                ),
              ),
              onPressed: () => notifier.setPlaybackMode(PlaybackMode.play),
            ),
          ] else ...[
            // Restart button
            IconButton(
              icon: const Icon(Icons.replay_rounded),
              tooltip: 'Restart Playground',
              onPressed: () => notifier.restartPlayback(),
            ),
            const SizedBox(width: kSpaceSM),
            // Stop button
            ElevatedButton.icon(
              icon: const Icon(Icons.stop_rounded, size: 18),
              label: const Text('Stop'),
              style: ElevatedButton.styleFrom(
                backgroundColor: kColorAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: kSpaceMD,
                  vertical: kSpaceSM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kRadiusMD),
                ),
              ),
              onPressed: () => notifier.setPlaybackMode(PlaybackMode.edit),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Left toolbar layout
// ---------------------------------------------------------------------------

class _EditorToolbar extends StatelessWidget {
  const _EditorToolbar({
    required this.isLibraryOpen,
    required this.onToggleLibrary,
    this.libraryButtonKey,
  });

  final bool isLibraryOpen;
  final VoidCallback onToggleLibrary;
  final Key? libraryButtonKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      decoration: const BoxDecoration(
        color: kColorSurface,
        border: Border(right: BorderSide(color: kColorBorder)),
      ),
      child: Column(
        children: [
          const SizedBox(height: kSpaceMD),
          // Library toggle button
          IconButton(
            key: libraryButtonKey,
            icon: Icon(
              Icons.category_rounded,
              color: isLibraryOpen ? kColorPrimary : kColorTextSecondary,
            ),
            tooltip: 'Object Library',
            onPressed: onToggleLibrary,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
