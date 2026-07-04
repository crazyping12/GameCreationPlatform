/// Game Creation Platform
/// InformationModel represents variables in a project.
/// Named "Information" for beginner approachability.
library;

enum InformationType {
  number,
  text,
  boolean,
  timer;

  String toJson() => name;

  static InformationType fromJson(String json) {
    return InformationType.values.firstWhere(
      (e) => e.name == json,
      orElse: () => InformationType.text,
    );
  }
}

class InformationModel {
  const InformationModel({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
  });

  final String id;
  final String name;
  final InformationType type;
  final dynamic value;

  InformationModel copyWith({
    String? id,
    String? name,
    InformationType? type,
    dynamic value,
  }) {
    return InformationModel(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      value: value ?? this.value,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type.toJson(),
      'value': value,
    };
  }

  factory InformationModel.fromMap(Map<String, dynamic> map) {
    final type = InformationType.fromJson(map['type'] as String);
    return InformationModel(
      id: map['id'] as String,
      name: map['name'] as String,
      type: type,
      value: map['value'],
    );
  }
}
