/// Game Creation Platform
/// WorldModel defines environmental settings for the scenes.
library;

class WorldModel {
  const WorldModel({
    required this.id,
    required this.name,
    required this.background,
    required this.skyColor, // HEX representation, e.g. '#1A1C29'
    required this.gravity,
    this.ambientSound,
  });

  final String id;
  final String name;
  final String background;
  final String skyColor;
  final double gravity;
  final String? ambientSound;

  WorldModel copyWith({
    String? id,
    String? name,
    String? background,
    String? skyColor,
    double? gravity,
    String? ambientSound,
  }) {
    return WorldModel(
      id: id ?? this.id,
      name: name ?? this.name,
      background: background ?? this.background,
      skyColor: skyColor ?? this.skyColor,
      gravity: gravity ?? this.gravity,
      ambientSound: ambientSound ?? this.ambientSound,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'background': background,
      'skyColor': skyColor,
      'gravity': gravity,
      'ambientSound': ambientSound,
    };
  }

  factory WorldModel.fromMap(Map<String, dynamic> map) {
    return WorldModel(
      id: map['id'] as String,
      name: map['name'] as String,
      background: map['background'] as String,
      skyColor: map['skyColor'] as String,
      gravity: (map['gravity'] as num).toDouble(),
      ambientSound: map['ambientSound'] as String?,
    );
  }
}
