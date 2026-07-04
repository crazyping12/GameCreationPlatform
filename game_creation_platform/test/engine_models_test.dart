import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/game/models/project_model.dart';
import 'package:game_creation_platform/src/game/models/world_model.dart';
import 'package:game_creation_platform/src/game/models/scene_model.dart';
import 'package:game_creation_platform/src/game/models/object_model.dart';
import 'package:game_creation_platform/src/game/models/skill_model.dart';
import 'package:game_creation_platform/src/game/models/information_model.dart';
import 'package:game_creation_platform/src/game/models/brain_model.dart';
import 'package:game_creation_platform/src/game/state/selection_manager.dart';
import 'package:game_creation_platform/src/game/state/history_manager.dart';

void main() {
  group('Engine Models Serialization', () {
    test('JSON serialization & deserialization', () {
      final now = DateTime.now();

      final world = WorldModel(
        id: 'w1',
        name: 'Forest Theme',
        background: 'forest.png',
        skyColor: '#87CEEB',
        gravity: 9.8,
        ambientSound: 'birds.mp3',
      );

      final skill = SkillModel(
        id: 's1',
        name: 'Super Jump',
        type: 'jump',
        properties: {'force': 450.0},
      );

      final variable = InformationModel(
        id: 'i1',
        name: 'Score',
        type: InformationType.number,
        value: 10,
      );

      final action = BrainAction(
        id: 'a1',
        type: 'playSound',
        properties: {'sound': 'coin.wav'},
      );

      final condition = BrainCondition(
        id: 'c1',
        leftOperand: 'i1',
        operator: '==',
        rightOperand: '10',
      );

      final event = BrainEvent(
        id: 'e1',
        type: 'objectClicked',
        properties: {},
        conditions: [condition],
        actions: [action],
      );

      final object = ObjectModel(
        id: 'o1',
        name: 'Player 1',
        positionX: 100.0,
        positionY: 200.0,
        rotation: 0.0,
        scaleX: 1.0,
        scaleY: 1.0,
        visible: true,
        layer: 1,
        type: 'character',
        assetReference: 'player.png',
        skills: ['s1'],
        brain: BrainModel(events: [event]),
        information: [variable],
      );

      final scene = SceneModel(
        id: 'sc1',
        name: 'Level 1',
        worldId: 'w1',
        objects: [object],
        sharedInformation: [variable],
      );

      final project = ProjectModel(
        id: 'p1',
        name: 'My New Adventure',
        thumbnail: 'thumb.png',
        createdAt: now,
        updatedAt: now,
        version: '1.0.0',
        creator: 'Young Creator',
        worlds: [world],
        scenes: [scene],
        skills: [skill],
      );

      // Serialize
      final jsonStr = project.toJson();
      expect(jsonStr, isNotEmpty);

      // Deserialize
      final reconstructed = ProjectModel.fromJson(jsonStr);

      // Validate
      expect(reconstructed.id, equals('p1'));
      expect(reconstructed.name, equals('My New Adventure'));
      expect(reconstructed.worlds.first.name, equals('Forest Theme'));
      expect(reconstructed.scenes.first.name, equals('Level 1'));
      expect(reconstructed.scenes.first.objects.first.name, equals('Player 1'));
      expect(
        reconstructed.scenes.first.objects.first.brain.events.first.type,
        equals('objectClicked'),
      );
      expect(
        reconstructed.scenes.first.objects.first.brain.events.first.actions.first.type,
        equals('playSound'),
      );
      expect(reconstructed.skills.first.name, equals('Super Jump'));
    });
  });

  group('SelectionManager Tests', () {
    test('Track and toggle selection', () {
      final manager = SelectionManager();

      expect(manager.selectedObjectIds, isEmpty);

      // Select single
      manager.selectObject('obj1');
      expect(manager.selectedObjectIds, contains('obj1'));
      expect(manager.isSelected('obj1'), isTrue);

      // Select another single (clears previous)
      manager.selectObject('obj2');
      expect(manager.selectedObjectIds, contains('obj2'));
      expect(manager.selectedObjectIds, isNot(contains('obj1')));

      // Toggle
      manager.toggleSelection('obj2');
      expect(manager.selectedObjectIds, isEmpty);

      // Select multiple
      manager.selectMultiple(['obj1', 'obj2', 'obj3']);
      expect(manager.selectedObjectIds, hasLength(3));
      expect(manager.selectedObjectIds, containsAll(['obj1', 'obj2', 'obj3']));

      // Clear
      manager.clearSelection();
      expect(manager.selectedObjectIds, isEmpty);
    });
  });

  group('HistoryManager Undo/Redo Tests', () {
    test('Undo & Redo state cycle', () {
      final now = DateTime.now();
      final initialProject = ProjectModel(
        id: 'p1',
        name: 'Initial Name',
        createdAt: now,
        updatedAt: now,
        version: '1.0.0',
        creator: 'Creator',
        worlds: [],
        scenes: [],
        skills: [],
      );

      final manager = HistoryManager(initialProject: initialProject);

      expect(manager.canUndo, isFalse);
      expect(manager.canRedo, isFalse);

      // Make change 1
      final state1 = initialProject.copyWith(name: 'Name Change 1');
      manager.executeStateChange(state1);
      expect(manager.currentProject.name, equals('Name Change 1'));
      expect(manager.canUndo, isTrue);
      expect(manager.canRedo, isFalse);

      // Make change 2
      final state2 = state1.copyWith(name: 'Name Change 2');
      manager.executeStateChange(state2);
      expect(manager.currentProject.name, equals('Name Change 2'));
      expect(manager.canUndo, isTrue);

      // Undo 1
      manager.undo();
      expect(manager.currentProject.name, equals('Name Change 1'));
      expect(manager.canUndo, isTrue);
      expect(manager.canRedo, isTrue);

      // Undo 2
      manager.undo();
      expect(manager.currentProject.name, equals('Initial Name'));
      expect(manager.canUndo, isFalse);
      expect(manager.canRedo, isTrue);

      // Redo 1
      manager.redo();
      expect(manager.currentProject.name, equals('Name Change 1'));
      expect(manager.canUndo, isTrue);
      expect(manager.canRedo, isTrue);

      // New change clears redo stack
      final state3 = state1.copyWith(name: 'New Custom Branch');
      manager.executeStateChange(state3);
      expect(manager.currentProject.name, equals('New Custom Branch'));
      expect(manager.canRedo, isFalse);
    });
  });
}
