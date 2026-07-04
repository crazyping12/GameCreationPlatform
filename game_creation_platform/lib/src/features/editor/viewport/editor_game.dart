/// Game Creation Platform
/// EditorGame is the interactive FlameViewport rendering active objects.
library;

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../state/editor_notifier.dart';
import 'editor_object_component.dart';

class EditorGame extends FlameGame {
  EditorGame({required this.notifier});

  final EditorNotifier notifier;

  // Cache of active object components mapped by their unique object ID.
  final Map<String, EditorObjectComponent> _components = {};

  @override
  Future<void> onLoad() async {
    // Scaffold initial components.
    _syncComponents();
    notifier.addListener(_syncComponents);
  }

  @override
  void onRemove() {
    notifier.removeListener(_syncComponents);
    super.onRemove();
  }

  @override
  Color backgroundColor() {
    // Draw background color matching the active scene's sky color.
    final hex = notifier.activeWorld?.skyColor ?? '#1E1B33';
    final cleanHex = hex.replaceAll('#', '');
    if (cleanHex.length == 6) {
      return Color(int.parse('FF$cleanHex', radix: 16));
    }
    return const Color(0xFF1E1B33);
  }

  @override
  void render(Canvas canvas) {
    // Render the grid background first.
    _drawGrid(canvas);
    super.render(canvas);
  }

  /// Synchronises canvas components with the active scene's data model.
  void _syncComponents() {
    final scene = notifier.activeScene;
    if (scene == null) return;

    final activeIds = scene.objects.map((o) => o.id).toSet();

    // 1. Remove components no longer present in the scene.
    final idsToRemove = _components.keys.where((id) => !activeIds.contains(id)).toList();
    for (final id in idsToRemove) {
      final comp = _components.remove(id);
      if (comp != null) {
        comp.removeFromParent();
      }
    }

    // 2. Add new components.
    for (final model in scene.objects) {
      if (!_components.containsKey(model.id)) {
        final comp = EditorObjectComponent(model: model, notifier: notifier);
        _components[model.id] = comp;
        world.add(comp);
      }
    }
  }

  void _drawGrid(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0xFF3D3861).withValues(alpha: 0.15)
      ..strokeWidth = 1.0;

    const spacing = 50.0;
    final zoom = camera.viewfinder.zoom;
    final camX = camera.viewfinder.position.x;
    final camY = camera.viewfinder.position.y;

    final halfWidth = size.x / 2;
    final halfHeight = size.y / 2;

    // Convert screen corners to world space.
    final left = camX - halfWidth / zoom;
    final right = camX + halfWidth / zoom;
    final top = camY - halfHeight / zoom;
    final bottom = camY + halfHeight / zoom;

    // Align to grid spacing.
    final startX = (left / spacing).floor() * spacing;
    final endX = (right / spacing).ceil() * spacing;
    final startY = (top / spacing).floor() * spacing;
    final endY = (bottom / spacing).ceil() * spacing;

    for (double x = startX; x <= endX; x += spacing) {
      final screenX = (x - camX) * zoom + halfWidth;
      canvas.drawLine(Offset(screenX, 0), Offset(screenX, size.y), paint);
    }
    for (double y = startY; y <= endY; y += spacing) {
      final screenY = (y - camY) * zoom + halfHeight;
      canvas.drawLine(Offset(0, screenY), Offset(size.x, screenY), paint);
    }
  }
}
