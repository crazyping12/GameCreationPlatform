/// Game Creation Platform
/// SceneModel defines a specific layout of Objects and shared scene variables.
library;

import 'information_model.dart';
import 'object_model.dart';

class SceneModel {
  const SceneModel({
    required this.id,
    required this.name,
    required this.worldId,
    required this.objects,
    required this.sharedInformation,
  });

  final String id;
  final String name;
  final String worldId; // references a WorldModel
  final List<ObjectModel> objects;
  final List<InformationModel> sharedInformation; // scene-wide variables

  SceneModel copyWith({
    String? id,
    String? name,
    String? worldId,
    List<ObjectModel>? objects,
    List<InformationModel>? sharedInformation,
  }) {
    return SceneModel(
      id: id ?? this.id,
      name: name ?? this.name,
      worldId: worldId ?? this.worldId,
      objects: objects ?? List<ObjectModel>.from(this.objects),
      sharedInformation: sharedInformation ??
          List<InformationModel>.from(this.sharedInformation),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'worldId': worldId,
      'objects': objects.map((o) => o.toMap()).toList(),
      'sharedInformation': sharedInformation.map((i) => i.toMap()).toList(),
    };
  }

  factory SceneModel.fromMap(Map<String, dynamic> map) {
    return SceneModel(
      id: map['id'] as String,
      name: map['name'] as String,
      worldId: map['worldId'] as String,
      objects: (map['objects'] as List)
          .map((o) => ObjectModel.fromMap(Map<String, dynamic>.from(o as Map)))
          .toList(),
      sharedInformation: (map['sharedInformation'] as List)
          .map((i) => InformationModel.fromMap(Map<String, dynamic>.from(i as Map)))
          .toList(),
    );
  }
}
