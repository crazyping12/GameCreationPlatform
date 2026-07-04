/// Game Creation Platform
/// ObjectModel represents placed elements in a Scene (e.g. character, platform).
library;

import 'brain_model.dart';
import 'information_model.dart';

class ObjectModel {
  const ObjectModel({
    required this.id,
    required this.name,
    required this.positionX,
    required this.positionY,
    required this.rotation,
    required this.scaleX,
    required this.scaleY,
    required this.visible,
    required this.layer,
    required this.type,
    required this.assetReference,
    required this.skills,
    required this.brain,
    required this.information,
  });

  final String id;
  final String name;
  final double positionX;
  final double positionY;
  final double rotation;
  final double scaleX;
  final double scaleY;
  final bool visible;
  final int layer;
  final String type; // e.g. 'character', 'platform', 'obstacle'
  final String assetReference; // sprite/animation asset reference
  final List<String> skills; // list of skill IDs attached
  final BrainModel brain;
  final List<InformationModel> information; // variables attached to object

  ObjectModel copyWith({
    String? id,
    String? name,
    double? positionX,
    double? positionY,
    double? rotation,
    double? scaleX,
    double? scaleY,
    bool? visible,
    int? layer,
    String? type,
    String? assetReference,
    List<String>? skills,
    BrainModel? brain,
    List<InformationModel>? information,
  }) {
    return ObjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      positionX: positionX ?? this.positionX,
      positionY: positionY ?? this.positionY,
      rotation: rotation ?? this.rotation,
      scaleX: scaleX ?? this.scaleX,
      scaleY: scaleY ?? this.scaleY,
      visible: visible ?? this.visible,
      layer: layer ?? this.layer,
      type: type ?? this.type,
      assetReference: assetReference ?? this.assetReference,
      skills: skills ?? List<String>.from(this.skills),
      brain: brain ?? this.brain.copyWith(),
      information: information ?? List<InformationModel>.from(this.information),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'positionX': positionX,
      'positionY': positionY,
      'rotation': rotation,
      'scaleX': scaleX,
      'scaleY': scaleY,
      'visible': visible,
      'layer': layer,
      'type': type,
      'assetReference': assetReference,
      'skills': skills,
      'brain': brain.toMap(),
      'information': information.map((i) => i.toMap()).toList(),
    };
  }

  factory ObjectModel.fromMap(Map<String, dynamic> map) {
    return ObjectModel(
      id: map['id'] as String,
      name: map['name'] as String,
      positionX: (map['positionX'] as num).toDouble(),
      positionY: (map['positionY'] as num).toDouble(),
      rotation: (map['rotation'] as num).toDouble(),
      scaleX: (map['scaleX'] as num).toDouble(),
      scaleY: (map['scaleY'] as num).toDouble(),
      visible: map['visible'] as bool,
      layer: (map['layer'] as num).toInt(),
      type: map['type'] as String,
      assetReference: map['assetReference'] as String,
      skills: List<String>.from(map['skills'] as List),
      brain: BrainModel.fromMap(Map<String, dynamic>.from(map['brain'] as Map)),
      information: (map['information'] as List)
          .map((i) => InformationModel.fromMap(Map<String, dynamic>.from(i as Map)))
          .toList(),
    );
  }
}
