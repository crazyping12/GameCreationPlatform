/// Game Creation Platform
/// JourneyNotifier manages structured chapter/mission states,
/// unlock sequences, unlocked Knowledge Cards, and SharedPreferences persistence.
library;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/logging/app_logger.dart';
import '../../../core/storage/project_storage.dart';

final _log = AppLogger.named('JourneyNotifier');

class MissionModel {
  const MissionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.unlocked,
    required this.completed,
    required this.knowledgeCardTitle,
    required this.knowledgeCardContent,
    required this.knowledgeCardEmoji,
  });

  final String id;
  final String title;
  final String description;
  final bool unlocked;
  final bool completed;
  final String knowledgeCardTitle;
  final String knowledgeCardContent;
  final String knowledgeCardEmoji;

  MissionModel copyWith({
    bool? unlocked,
    bool? completed,
  }) {
    return MissionModel(
      id: id,
      title: title,
      description: description,
      unlocked: unlocked ?? this.unlocked,
      completed: completed ?? this.completed,
      knowledgeCardTitle: knowledgeCardTitle,
      knowledgeCardContent: knowledgeCardContent,
      knowledgeCardEmoji: knowledgeCardEmoji,
    );
  }
}

class JourneyNotifier extends ChangeNotifier {
  JourneyNotifier() {
    _loadProgress();
  }

  static const _prefKey = 'gcp_completed_missions';

  // Seed default missions representing Chapter 1
  List<MissionModel> _missions = [
    const MissionModel(
      id: 'm1_place_hero',
      title: 'Place Your Hero',
      description: 'Open the object library and drag Fox 🦊 onto the canvas.',
      unlocked: true,
      completed: false,
      knowledgeCardTitle: 'Game Objects',
      knowledgeCardContent: 'Objects are the building blocks of every game. A character, a solid brick platform, a hazardous fire, or a shiny collectible gem are all objects that carry properties like position coordinates, scale, and angle.',
      knowledgeCardEmoji: '🦊',
    ),
    const MissionModel(
      id: 'm2_play_test',
      title: 'Test Your Game',
      description: 'Click Play to test Fox in action using Arrow keys/WASD and Space to jump!',
      unlocked: false,
      completed: false,
      knowledgeCardTitle: 'The Playground',
      knowledgeCardContent: 'Testing is a natural part of creating. The Playground allows you to instantly test your game to see how physics and key steering behave. Click Stop at any point to snap objects back to their editing positions.',
      knowledgeCardEmoji: '🎮',
    ),
  ];

  List<MissionModel> get missions => List.unmodifiable(_missions);

  String? _activeMissionId;
  String? get activeMissionId => _activeMissionId;

  MissionModel? get activeMission {
    if (_activeMissionId == null) return null;
    return _missions.firstWhere((m) => m.id == _activeMissionId, orElse: () => _missions.first);
  }

  void startMission(String id) {
    final missionIndex = _missions.indexWhere((m) => m.id == id);
    if (missionIndex != -1 && _missions[missionIndex].unlocked) {
      _activeMissionId = id;
      notifyListeners();
    }
  }

  void exitActiveMission() {
    _activeMissionId = null;
    notifyListeners();
  }

  /// Completes a mission by ID, unlocking the next mission and returning the completed mission object.
  Future<MissionModel?> completeMission(String id) async {
    final index = _missions.indexWhere((m) => m.id == id);
    if (index == -1) return null;

    final original = _missions[index];
    if (original.completed) return null;

    final updatedMissions = [..._missions];
    updatedMissions[index] = original.copyWith(completed: true);

    // Unlock the subsequent mission in the chain
    if (index + 1 < updatedMissions.length) {
      final next = updatedMissions[index + 1];
      updatedMissions[index + 1] = next.copyWith(unlocked: true);
    }

    _missions = updatedMissions;
    notifyListeners();

    // Persist completed mission list to disk
    await _saveProgress();
    return original;
  }

  /// Resets all mission progress (for testing or restarting progression)
  Future<void> resetProgress() async {
    _missions = [
      _missions[0].copyWith(unlocked: true, completed: false),
      _missions[1].copyWith(unlocked: false, completed: false),
    ];
    _activeMissionId = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey);

    // Delete all saved journey project files so missions start fresh.
    await _deleteJourneyProjectFiles();
  }

  /// Deletes the saved .gcp files for all journey missions so that,
  /// on next launch, each mission starts from a clean slate.
  Future<void> _deleteJourneyProjectFiles() async {
    try {
      final storage = ProjectStorage.instance;
      for (final mission in _missions) {
        final file = storage.projectFile('journey_project_${mission.id}');
        if (await file.exists()) {
          await file.delete();
        }
      }
    } catch (e, st) {
      // Graceful fallback in test environments where storage may not exist.
      _log.w('Failed to delete journey project files', error: e, stackTrace: st);
    }
  }

  Future<void> _loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final completedIds = prefs.getStringList(_prefKey) ?? [];
      if (completedIds.isEmpty) return;

      final updatedMissions = [..._missions];
      for (final completedId in completedIds) {
        final idx = updatedMissions.indexWhere((m) => m.id == completedId);
        if (idx != -1) {
          updatedMissions[idx] = updatedMissions[idx].copyWith(completed: true);
          // Auto unlock next mission
          if (idx + 1 < updatedMissions.length) {
            updatedMissions[idx + 1] = updatedMissions[idx + 1].copyWith(unlocked: true);
          }
        }
      }
      _missions = updatedMissions;
      notifyListeners();
    } catch (e, st) {
      // Graceful fallback if SharedPreferences is not initialised in unit test runners.
      _log.w('Failed to load journey progress', error: e, stackTrace: st);
    }
  }

  Future<void> _saveProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final completedIds = _missions
          .where((m) => m.completed)
          .map((m) => m.id)
          .toList();
      await prefs.setStringList(_prefKey, completedIds);
    } catch (e, st) {
      // Graceful fallback inside test environments.
      _log.w('Failed to save journey progress', error: e, stackTrace: st);
    }
  }
}
