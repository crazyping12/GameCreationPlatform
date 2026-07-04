import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:game_creation_platform/src/core/storage/project_storage.dart';
import 'package:game_creation_platform/src/game/models/project_model.dart';
import 'package:game_creation_platform/src/game/models/scene_model.dart';
import 'package:game_creation_platform/src/game/models/object_model.dart';
import 'package:game_creation_platform/src/game/models/world_model.dart';
import 'package:game_creation_platform/src/game/models/brain_model.dart';
import 'package:game_creation_platform/src/features/editor/state/editor_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Playground & Playback Mode Tests', () {
    late Directory tempDir;
    late ProjectModel project;
    late EditorNotifier notifier;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      tempDir = Directory.systemTemp.createTempSync('gcp_playground_test');
      ProjectStorage.initMock(tempDir);

      final now = DateTime.now();
      project = ProjectModel(
        id: 'playground_test_project',
        name: 'Playground Test Project',
        createdAt: now,
        updatedAt: now,
        version: '1.0.0',
        creator: 'Tester',
        worlds: [
          const WorldModel(
            id: 'world_1',
            name: 'Forest Theme',
            background: 'forest.png',
            skyColor: '#1A1C29',
            gravity: 9.8,
          ),
        ],
        scenes: [
          const SceneModel(
            id: 'scene_1',
            name: 'Level 1',
            worldId: 'world_1',
            objects: [],
            sharedInformation: [],
          ),
        ],
        skills: [],
      );

      notifier = EditorNotifier(project: project);
    });

    tearDown(() {
      try {
        tempDir.deleteSync(recursive: true);
      } catch (_) {}
    });

    test('Initial mode should be Edit', () {
      expect(notifier.playbackMode, equals(PlaybackMode.edit));
    });

    test('Mode transition to Play and Stop', () {
      final characterObj = ObjectModel(
        id: 'char_id',
        name: 'Fox',
        positionX: 50.0,
        positionY: 10.0,
        rotation: 0.0,
        scaleX: 1.0,
        scaleY: 1.0,
        visible: true,
        layer: 1,
        type: 'character',
        assetReference: '🦊',
        skills: const [],
        brain: const BrainModel(events: []),
        information: const [],
      );
      notifier.addObject(characterObj);

      // Transition to Play Mode (which triggers save)
      notifier.setPlaybackMode(PlaybackMode.play);
      expect(notifier.playbackMode, equals(PlaybackMode.play));

      // Simulate physics updating character position locally
      notifier.updateObjectTransform('char_id', x: 200.0, y: 350.0, isTemporary: true);
      expect(notifier.activeScene?.objects.first.positionX, equals(200.0));

      // Stop play session -> should restore positions to original snapshot coordinates!
      notifier.setPlaybackMode(PlaybackMode.edit);
      expect(notifier.playbackMode, equals(PlaybackMode.edit));
      expect(notifier.activeScene?.objects.first.positionX, equals(50.0));
      expect(notifier.activeScene?.objects.first.positionY, equals(10.0));
    });

    test('Quick Restart restores snapshots but remains in Play mode', () {
      final characterObj = ObjectModel(
        id: 'char_id',
        name: 'Fox',
        positionX: 50.0,
        positionY: 10.0,
        rotation: 0.0,
        scaleX: 1.0,
        scaleY: 1.0,
        visible: true,
        layer: 1,
        type: 'character',
        assetReference: '🦊',
        skills: const [],
        brain: const BrainModel(events: []),
        information: const [],
      );
      notifier.addObject(characterObj);

      // Start play
      notifier.setPlaybackMode(PlaybackMode.play);
      // Simulate physics coordinates drift
      notifier.updateObjectTransform('char_id', x: -100.0, y: 500.0, isTemporary: true);

      // Trigger quick restart
      notifier.restartPlayback();
      expect(notifier.playbackMode, equals(PlaybackMode.play)); // remains in play mode
      expect(notifier.activeScene?.objects.first.positionX, equals(50.0)); // coordinates reverted
      expect(notifier.activeScene?.objects.first.positionY, equals(10.0));
    });
  });
}
