/// Game Creation Platform
/// ProjectModel represents a complete project file.
library;

import 'dart:convert';
import 'scene_model.dart';
import 'skill_model.dart';
import 'world_model.dart';

class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.name,
    this.thumbnail,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
    required this.creator,
    required this.worlds,
    required this.scenes,
    required this.skills,
  });

  final String id;
  final String name;
  final String? thumbnail;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String version;
  final String creator;
  final List<WorldModel> worlds;
  final List<SceneModel> scenes;
  final List<SkillModel> skills; // Project-wide custom/shared skills library

  ProjectModel copyWith({
    String? id,
    String? name,
    String? thumbnail,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? version,
    String? creator,
    List<WorldModel>? worlds,
    List<SceneModel>? scenes,
    List<SkillModel>? skills,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      thumbnail: thumbnail ?? this.thumbnail,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      creator: creator ?? this.creator,
      worlds: worlds ?? List<WorldModel>.from(this.worlds),
      scenes: scenes ?? List<SceneModel>.from(this.scenes),
      skills: skills ?? List<SkillModel>.from(this.skills),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'thumbnail': thumbnail,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'version': version,
      'creator': creator,
      'worlds': worlds.map((w) => w.toMap()).toList(),
      'scenes': scenes.map((s) => s.toMap()).toList(),
      'skills': skills.map((sk) => sk.toMap()).toList(),
    };
  }

  factory ProjectModel.fromMap(Map<String, dynamic> map) {
    return ProjectModel(
      id: map['id'] as String,
      name: map['name'] as String,
      thumbnail: map['thumbnail'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      version: map['version'] as String,
      creator: map['creator'] as String,
      worlds: (map['worlds'] as List)
          .map((w) => WorldModel.fromMap(Map<String, dynamic>.from(w as Map)))
          .toList(),
      scenes: (map['scenes'] as List)
          .map((s) => SceneModel.fromMap(Map<String, dynamic>.from(s as Map)))
          .toList(),
      skills: (map['skills'] as List)
          .map((sk) => SkillModel.fromMap(Map<String, dynamic>.from(sk as Map)))
          .toList(),
    );
  }

  String toJson() => json.encode(toMap());

  factory ProjectModel.fromJson(String source) =>
      ProjectModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
