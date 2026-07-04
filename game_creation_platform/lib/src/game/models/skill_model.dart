/// Game Creation Platform
/// SkillModel defines capabilities that can be attached to objects.
library;

class SkillModel {
  const SkillModel({
    required this.id,
    required this.name,
    required this.type,
    required this.properties,
  });

  final String id;
  final String name;
  final String type; // e.g. 'jump', 'move', 'rotate', 'follow'
  final Map<String, dynamic> properties; // e.g. {'speed': 100.0, 'force': 250.0}

  SkillModel copyWith({
    String? id,
    String? name,
    String? type,
    Map<String, dynamic>? properties,
  }) {
    return SkillModel(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      properties: properties ?? Map<String, dynamic>.from(this.properties),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'properties': properties,
    };
  }

  factory SkillModel.fromMap(Map<String, dynamic> map) {
    return SkillModel(
      id: map['id'] as String,
      name: map['name'] as String,
      type: map['type'] as String,
      properties: Map<String, dynamic>.from(map['properties'] as Map),
    );
  }
}
