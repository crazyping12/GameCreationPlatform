/// Game Creation Platform
/// EditorObjectComponent renders a single Object inside the editor's Flame canvas.
/// Supports tapping to select and dragging to move.
library;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../game/models/object_model.dart';
import '../state/editor_notifier.dart';

class EditorObjectComponent extends PositionComponent
    with TapCallbacks, DragCallbacks {
  EditorObjectComponent({
    required this.model,
    required this.notifier,
  }) : super(
          position: Vector2(model.positionX, model.positionY),
          angle: model.rotation,
          scale: Vector2(model.scaleX, model.scaleY),
          size: Vector2.all(48.0),
          anchor: Anchor.center,
          priority: model.layer,
        );

  final ObjectModel model;
  final EditorNotifier notifier;

  bool _isDragging = false;
  double _velocityY = 0.0;
  late final TextPainter _textPainter;

  @override
  Future<void> onLoad() async {
    // Render objects visually using the exact chosen emoji sprite.
    final emoji = model.assetReference;
    _textPainter = TextPainter(
      text: TextSpan(
        text: emoji,
        style: const TextStyle(fontSize: 36),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (notifier.playbackMode == PlaybackMode.play) {
      // 1. If we are a character, simulate simple platform-bounded gravity physics!
      if (model.type == 'character') {
        // Accelerate downwards
        final gravity = (notifier.activeWorld?.gravity ?? 9.8) * 35.0; // scale gravity logically
        _velocityY += gravity * dt;
        position.y += _velocityY * dt;

        // Bounding box collision detection against platform objects in the scene
        final charBottom = position.y + size.y / 2;
        final charLeft = position.x - size.x / 2;
        final charRight = position.x + size.x / 2;

        bool onGround = false;
        if (parent != null) {
          for (final sibling in parent!.children.whereType<EditorObjectComponent>()) {
            if (sibling.model.id == model.id) continue;
            // Treat platforms as solid floors
            if (sibling.model.type == 'platform') {
              final platTop = sibling.position.y - sibling.size.y / 2;
              final platLeft = sibling.position.x - sibling.size.x / 2;
              final platRight = sibling.position.x + sibling.size.x / 2;

              // Check horizontal overlap
              if (charRight > platLeft && charLeft < platRight) {
                // If character falls onto platform top, land it!
                if (charBottom >= platTop && charBottom - _velocityY * dt <= platTop + 4.0) {
                  position.y = platTop - size.y / 2;
                  _velocityY = 0.0;
                  onGround = true;
                  break;
                }
              }
            }
          }
        }

        // 2. Keyboard steer movement!
        final keys = HardwareKeyboard.instance;
        final isLeftPressed = keys.isLogicalKeyPressed(LogicalKeyboardKey.arrowLeft) ||
            keys.isLogicalKeyPressed(LogicalKeyboardKey.keyA);
        final isRightPressed = keys.isLogicalKeyPressed(LogicalKeyboardKey.arrowRight) ||
            keys.isLogicalKeyPressed(LogicalKeyboardKey.keyD);
        final isJumpPressed = keys.isLogicalKeyPressed(LogicalKeyboardKey.space) ||
            keys.isLogicalKeyPressed(LogicalKeyboardKey.arrowUp) ||
            keys.isLogicalKeyPressed(LogicalKeyboardKey.keyW);

        if (isLeftPressed) {
          position.x -= 180.0 * dt;
        }
        if (isRightPressed) {
          position.x += 180.0 * dt;
        }
        if (isJumpPressed && onGround) {
          _velocityY = -280.0; // Jump upward impulse
        }
      }
    } else {
      _velocityY = 0.0;
      // If not in Play mode and not actively dragging, keep our transforms synced with the latest notifier state.
      if (!_isDragging) {
        final latest = notifier.activeScene?.objects
            .firstWhere((o) => o.id == model.id, orElse: () => model);
        if (latest != null) {
          position.setValues(latest.positionX, latest.positionY);
          angle = latest.rotation;
          scale.setValues(latest.scaleX, latest.scaleY);
          priority = latest.layer;
        }
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Draw the emoji sprite centered inside our bounding box.
    final offset = Offset(
      (size.x - _textPainter.width) / 2,
      (size.y - _textPainter.height) / 2,
    );
    _textPainter.paint(canvas, offset);

    // Draw a dotted selection border if this object is selected.
    final isSelected = notifier.selectionManager.isSelected(model.id);
    if (isSelected) {
      _drawSelectionHighlight(canvas);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (notifier.playbackMode == PlaybackMode.play) return;
    event.handled = true;
    notifier.selectionManager.selectObject(model.id);
  }

  @override
  void onDragStart(DragStartEvent event) {
    if (notifier.playbackMode == PlaybackMode.play) return;
    super.onDragStart(event);
    _isDragging = true;
    notifier.setIsDraggingObject(true);
    notifier.selectionManager.selectObject(model.id);
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    if (!_isDragging) return;
    if (notifier.playbackMode == PlaybackMode.play) return;
    
    // Convert localDelta back to parent/world coordinates.
    // 1. Multiply by component's scale to undo local scale transformation.
    // 2. Rotate by component's angle to undo local rotation transformation.
    final parentDelta = Vector2(
      event.localDelta.x * scale.x,
      event.localDelta.y * scale.y,
    )..rotate(angle);
    position += parentDelta;

    // Send temporary update to notifier so the side panel reflects coordinates live.
    notifier.updateObjectTransform(
      model.id,
      x: position.x,
      y: position.y,
      isTemporary: true,
    );
  }

  @override
  void onDragEnd(DragEndEvent event) {
    if (!_isDragging) return;
    super.onDragEnd(event);
    _isDragging = false;
    notifier.setIsDraggingObject(false);
    
    if (notifier.playbackMode == PlaybackMode.play) return;
    
    // Commit the final drag position to history stack.
    notifier.updateObjectTransform(
      model.id,
      x: position.x,
      y: position.y,
      isTemporary: false,
    );
  }

  void _drawSelectionHighlight(Canvas canvas) {
    final paint = Paint()
      ..color = kColorCompanion
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Draw a dashed bounding box around the element.
    const dashLength = 4.0;
    const dashSpace = 4.0;
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);

    // Simple dash border loop.
    double startX = rect.left;
    while (startX < rect.right) {
      canvas.drawLine(Offset(startX, rect.top), Offset(startX + dashLength, rect.top), paint);
      canvas.drawLine(Offset(startX, rect.bottom), Offset(startX + dashLength, rect.bottom), paint);
      startX += dashLength + dashSpace;
    }
    double startY = rect.top;
    while (startY < rect.bottom) {
      canvas.drawLine(Offset(rect.left, startY), Offset(rect.left, startY + dashLength), paint);
      canvas.drawLine(Offset(rect.right, startY), Offset(rect.right, startY + dashLength), paint);
      startY += dashLength + dashSpace;
    }
  }


}
