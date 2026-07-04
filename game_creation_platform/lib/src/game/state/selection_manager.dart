/// Game Creation Platform
/// SelectionManager tracks the active visual selection state in the editor.
library;

import 'package:flutter/foundation.dart';

class SelectionManager extends ChangeNotifier {
  final Set<String> _selectedObjectIds = {};

  Set<String> get selectedObjectIds => Set.unmodifiable(_selectedObjectIds);

  bool isSelected(String objectId) => _selectedObjectIds.contains(objectId);

  void selectObject(String objectId) {
    if (_selectedObjectIds.length == 1 && _selectedObjectIds.contains(objectId)) {
      return;
    }
    _selectedObjectIds.clear();
    _selectedObjectIds.add(objectId);
    notifyListeners();
  }

  void selectMultiple(Iterable<String> objectIds) {
    _selectedObjectIds.clear();
    _selectedObjectIds.addAll(objectIds);
    notifyListeners();
  }

  void deselectObject(String objectId) {
    if (_selectedObjectIds.remove(objectId)) {
      notifyListeners();
    }
  }

  void toggleSelection(String objectId) {
    if (_selectedObjectIds.contains(objectId)) {
      _selectedObjectIds.remove(objectId);
    } else {
      _selectedObjectIds.add(objectId);
    }
    notifyListeners();
  }

  void clearSelection() {
    if (_selectedObjectIds.isNotEmpty) {
      _selectedObjectIds.clear();
      notifyListeners();
    }
  }
}
