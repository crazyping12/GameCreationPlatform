/// Game Creation Platform
/// Flutter / Flame boundary prototype — validates that a Flame [GameWidget]
/// renders correctly inside a Flutter layout and that input events are
/// routed without conflicts.
///
/// This is the key M1 technical risk item. Once validated here,
/// the editor scene viewport (Milestone 3) and Playground (Milestone 4)
/// can be built with confidence.
library;

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_tokens.dart';

// ---------------------------------------------------------------------------
// Flame game — bouncing dot on a colour-cycling background
// ---------------------------------------------------------------------------

class _BoundaryTestGame extends FlameGame {
  double _hue = 0;

  @override
  Future<void> onLoad() async {
    // Pass the game size at load time so the dot knows its bounds.
    await add(_BouncingDot(size.clone()));
  }

  @override
  void update(double dt) {
    super.update(dt);
    _hue = (_hue + 30 * dt) % 360;
  }

  @override
  Color backgroundColor() =>
      HSVColor.fromAHSV(1.0, _hue, 0.6, 0.25).toColor();
}

// ---------------------------------------------------------------------------
// Bouncing dot component
// ---------------------------------------------------------------------------

class _BouncingDot extends PositionComponent {
  _BouncingDot(this._bounds) : super(size: Vector2.all(24.0));

  final Vector2 _bounds;
  final Paint _paint = Paint()..color = kColorCompanion;
  final Vector2 _velocity = Vector2(120.0, 80.0);

  @override
  Future<void> onLoad() async {
    position = _bounds / 2;
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += _velocity * dt;

    if (position.x <= 0 || position.x + width >= _bounds.x) {
      _velocity.x = -_velocity.x;
      position.x = position.x.clamp(0.0, _bounds.x - width);
    }
    if (position.y <= 0 || position.y + height >= _bounds.y) {
      _velocity.y = -_velocity.y;
      position.y = position.y.clamp(0.0, _bounds.y - height);
    }
  }

  @override
  void render(Canvas canvas) {
    canvas.drawCircle(
      Offset(width / 2, height / 2),
      width / 2,
      _paint,
    );
  }
}

// ---------------------------------------------------------------------------
// Flutter widget that embeds the prototype
// ---------------------------------------------------------------------------

/// Embeds the Flame boundary test game inside a Flutter card.
///
/// Used in the Home screen during M1 to prove the Flutter/Flame boundary works.
/// Replaced by the real scene viewport in Milestone 3.
class FlameBoundaryPrototype extends StatefulWidget {
  const FlameBoundaryPrototype({super.key});

  @override
  State<FlameBoundaryPrototype> createState() => _FlameBoundaryPrototypeState();
}

class _FlameBoundaryPrototypeState extends State<FlameBoundaryPrototype> {
  late final _BoundaryTestGame _game;

  @override
  void initState() {
    super.initState();
    _game = _BoundaryTestGame();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(kRadiusLG),
        border: Border.all(color: kColorBorder),
        boxShadow: kShadowMD,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // ── Flame canvas ──────────────────────────────────────────────
          GameWidget(game: _game),

          // ── Flutter overlay on top of Flame — proves co-existence ─────
          Positioned(
            top: kSpaceMD,
            left: kSpaceMD,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: kSpaceMD,
                vertical: kSpaceXS + 2,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(kRadiusFull),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 14,
                    color: kColorSuccess,
                  ),
                  const SizedBox(width: kSpaceXS),
                  Text(
                    'Flame + Flutter boundary active',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: kColorTextPrimary,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
