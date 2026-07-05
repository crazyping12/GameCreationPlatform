import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/features/journey/state/journey_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Journey Progression & Unlocks Tests', () {
    late JourneyNotifier journeyNotifier;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      journeyNotifier = JourneyNotifier();
    });

    test('Initial Journey structure and locks checks', () {
      final missions = journeyNotifier.missions;
      expect(missions, hasLength(2));

      // Mission 1 is unlocked by default, incomplete
      expect(missions[0].id, equals('m1_place_hero'));
      expect(missions[0].unlocked, isTrue);
      expect(missions[0].completed, isFalse);

      // Mission 2 is locked by default, incomplete
      expect(missions[1].id, equals('m2_play_test'));
      expect(missions[1].unlocked, isFalse);
      expect(missions[1].completed, isFalse);
    });

    test('Completing Mission 1 unlocks Mission 2', () async {
      final completedCard = await journeyNotifier.completeMission('m1_place_hero');
      expect(completedCard, isNotNull);
      expect(completedCard!.id, equals('m1_place_hero'));

      final missions = journeyNotifier.missions;
      // Mission 1 is now marked completed
      expect(missions[0].completed, isTrue);
      // Mission 2 is now unlocked!
      expect(missions[1].unlocked, isTrue);
      expect(missions[1].completed, isFalse);
    });

    test('Progress reset restores default progression state', () async {
      // Unlocks and completes all
      await journeyNotifier.completeMission('m1_place_hero');
      await journeyNotifier.completeMission('m2_play_test');

      expect(journeyNotifier.missions[0].completed, isTrue);
      expect(journeyNotifier.missions[1].completed, isTrue);

      // Reset progress
      await journeyNotifier.resetProgress();

      final resetMissions = journeyNotifier.missions;
      expect(resetMissions[0].completed, isFalse);
      expect(resetMissions[0].unlocked, isTrue);
      expect(resetMissions[1].completed, isFalse);
      expect(resetMissions[1].unlocked, isFalse);
    });
  });
}
