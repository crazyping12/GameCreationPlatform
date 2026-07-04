/// Game Creation Platform
/// BrainModel and nested components for the visual logic system.
library;

class BrainAction {
  const BrainAction({
    required this.id,
    required this.type,
    required this.properties,
  });

  final String id;
  final String type; // e.g. 'jump', 'move', 'changeInformation', 'playSound'
  final Map<String, dynamic> properties;

  BrainAction copyWith({
    String? id,
    String? type,
    Map<String, dynamic>? properties,
  }) {
    return BrainAction(
      id: id ?? this.id,
      type: type ?? this.type,
      properties: properties ?? Map<String, dynamic>.from(this.properties),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'properties': properties,
    };
  }

  factory BrainAction.fromMap(Map<String, dynamic> map) {
    return BrainAction(
      id: map['id'] as String,
      type: map['type'] as String,
      properties: Map<String, dynamic>.from(map['properties'] as Map),
    );
  }
}

class BrainCondition {
  const BrainCondition({
    required this.id,
    required this.leftOperand,
    required this.operator,
    required this.rightOperand,
  });

  final String id;
  final String leftOperand; // e.g. Info ID or constant value
  final String operator; // e.g. '==', '!=', '>', '<', '>=', '<='
  final String rightOperand; // e.g. Info ID or constant value

  BrainCondition copyWith({
    String? id,
    String? leftOperand,
    String? operator,
    String? rightOperand,
  }) {
    return BrainCondition(
      id: id ?? this.id,
      leftOperand: leftOperand ?? this.leftOperand,
      operator: operator ?? this.operator,
      rightOperand: rightOperand ?? this.rightOperand,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'leftOperand': leftOperand,
      'operator': operator,
      'rightOperand': rightOperand,
    };
  }

  factory BrainCondition.fromMap(Map<String, dynamic> map) {
    return BrainCondition(
      id: map['id'] as String,
      leftOperand: map['leftOperand'] as String,
      operator: map['operator'] as String,
      rightOperand: map['rightOperand'] as String,
    );
  }
}

class BrainEvent {
  const BrainEvent({
    required this.id,
    required this.type, // e.g. 'gameStart', 'objectClicked', 'objectTouched'
    required this.properties,
    required this.conditions,
    required this.actions,
  });

  final String id;
  final String type;
  final Map<String, dynamic> properties;
  final List<BrainCondition> conditions;
  final List<BrainAction> actions;

  BrainEvent copyWith({
    String? id,
    String? type,
    Map<String, dynamic>? properties,
    List<BrainCondition>? conditions,
    List<BrainAction>? actions,
  }) {
    return BrainEvent(
      id: id ?? this.id,
      type: type ?? this.type,
      properties: properties ?? Map<String, dynamic>.from(this.properties),
      conditions: conditions ?? List<BrainCondition>.from(this.conditions),
      actions: actions ?? List<BrainAction>.from(this.actions),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'properties': properties,
      'conditions': conditions.map((c) => c.toMap()).toList(),
      'actions': actions.map((a) => a.toMap()).toList(),
    };
  }

  factory BrainEvent.fromMap(Map<String, dynamic> map) {
    return BrainEvent(
      id: map['id'] as String,
      type: map['type'] as String,
      properties: Map<String, dynamic>.from(map['properties'] as Map),
      conditions: (map['conditions'] as List)
          .map((c) => BrainCondition.fromMap(Map<String, dynamic>.from(c as Map)))
          .toList(),
      actions: (map['actions'] as List)
          .map((a) => BrainAction.fromMap(Map<String, dynamic>.from(a as Map)))
          .toList(),
    );
  }
}

class BrainModel {
  const BrainModel({
    required this.events,
  });

  final List<BrainEvent> events;

  BrainModel copyWith({
    List<BrainEvent>? events,
  }) {
    return BrainModel(
      events: events ?? List<BrainEvent>.from(this.events),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'events': events.map((e) => e.toMap()).toList(),
    };
  }

  factory BrainModel.fromMap(Map<String, dynamic> map) {
    return BrainModel(
      events: (map['events'] as List)
          .map((e) => BrainEvent.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}
