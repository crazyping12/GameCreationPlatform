import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/game/models/project_model.dart';
import 'package:game_creation_platform/src/game/models/scene_model.dart';
import 'package:game_creation_platform/src/game/models/object_model.dart';
import 'package:game_creation_platform/src/game/models/world_model.dart';
import 'package:game_creation_platform/src/game/models/brain_model.dart';
import 'package:game_creation_platform/src/features/editor/state/editor_notifier.dart';

void main() {
  group('Scene Editor Integration Tests', () {
    late ProjectModel project;
    late EditorNotifier notifier;

    setUp(() {
      final now = DateTime.now();
      project = ProjectModel(
        id: 'test_project',
        name: 'Scene Test Project',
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

    test('Add object to scene', () {
      expect(notifier.activeScene?.objects, isEmpty);

      final object = ObjectModel(
        id: 'o_fox',
        name: 'Player Fox',
        positionX: 50.0,
        positionY: 100.0,
        rotation: 0.0,
        scaleX: 1.0,
        scaleY: 1.0,
        visible: true,
        layer: 1,
        type: 'character',
        assetReference: '🦊',
        skills: [],
        brain: const BrainModel(events: []),
        information: [],
      );

      notifier.addObject(object);

      expect(notifier.activeScene?.objects, hasLength(1));
      expect(notifier.activeScene?.objects.first.id, equals('o_fox'));
      expect(notifier.activeScene?.objects.first.name, equals('Player Fox'));
    });

    test('Selection updates property focus', () {
      final obj1 = ObjectModel(
        id: 'obj1',
        name: 'Fox',
        positionX: 0,
        positionY: 0,
        rotation: 0,
        scaleX: 1,
        scaleY: 1,
        visible: true,
        layer: 1,
        type: 'character',
        assetReference: '🦊',
        skills: [],
        brain: const BrainModel(events: []),
        information: [],
      );
      notifier.addObject(obj1);

      expect(notifier.selectionManager.selectedObjectIds, isEmpty);

      notifier.selectionManager.selectObject('obj1');
      expect(notifier.selectionManager.selectedObjectIds, contains('obj1'));
    });

    test('Undo & Redo operations for adding and moving objects', () {
      final obj1 = ObjectModel(
        id: 'obj1',
        name: 'Brick',
        positionX: 10.0,
        positionY: 20.0,
        rotation: 0,
        scaleX: 1,
        scaleY: 1,
        visible: true,
        layer: 1,
        type: 'platform',
        assetReference: '🧱',
        skills: [],
        brain: const BrainModel(events: []),
        information: [],
      );

      // 1. Add object
      notifier.addObject(obj1);
      expect(notifier.activeScene?.objects, hasLength(1));
      expect(notifier.historyManager.canUndo, isTrue);

      // 2. Drag & update position temporarily
      notifier.updateObjectTransform('obj1', x: 100.0, y: 120.0, isTemporary: true);
      // Value is updated locally
      expect(notifier.activeScene?.objects.first.positionX, equals(100.0));
      // But temporary changes do not create history snapshots
      expect(notifier.historyManager.canRedo, isFalse);

      // 3. Commit position change
      notifier.updateObjectTransform('obj1', x: 100.0, y: 120.0, isTemporary: false);

      // 4. Undo the move
      notifier.historyManager.undo();
      expect(notifier.activeScene?.objects.first.positionX, equals(10.0));
      expect(notifier.activeScene?.objects.first.positionY, equals(20.0));

      // 5. Undo the addition
      notifier.historyManager.undo();
      expect(notifier.activeScene?.objects, isEmpty);

      // 6. Redo the addition
      notifier.historyManager.redo();
      expect(notifier.activeScene?.objects, hasLength(1));
      expect(notifier.activeScene?.objects.first.positionX, equals(10.0));
    });

    test('Duplicate and delete selected objects', () {
      final obj1 = ObjectModel(
        id: 'obj1',
        name: 'Gem',
        positionX: 10.0,
        positionY: 10.0,
        rotation: 0,
        scaleX: 1,
        scaleY: 1,
        visible: true,
        layer: 1,
        type: 'collectible',
        assetReference: '💎',
        skills: [],
        brain: const BrainModel(events: []),
        information: [],
      );

      notifier.addObject(obj1);
      notifier.selectionManager.selectObject('obj1');

      // Duplicate
      notifier.duplicateSelected();
      expect(notifier.activeScene?.objects, hasLength(2));
      expect(notifier.activeScene?.objects[1].name, equals('Gem (Copy)'));

      // Delete
      notifier.selectionManager.selectObject('obj1');
      notifier.deleteSelected();
      expect(notifier.activeScene?.objects, hasLength(1));
      expect(notifier.activeScene?.objects.first.name, equals('Gem (Copy)'));
    });
  });
}
