/// Game Creation Platform
/// CompanionPointerOverlay — renders an animated pulsing highlight ring
/// around the widget referenced by [CompanionNotifier.pointerTarget].
///
/// Placed directly inside PlatformScaffold's Stack so it can freely position
/// itself over any widget on screen regardless of layout depth.
library;

import 'package:flutter/material.dart';
import '../core/theme/app_tokens.dart';
import 'companion_notifier.dart';

class CompanionPointerOverlay extends StatefulWidget {
  const CompanionPointerOverlay({required this.notifier, super.key});
  final CompanionNotifier notifier;

  @override
  State<CompanionPointerOverlay> createState() =>
      _CompanionPointerOverlayState();
}

class _CompanionPointerOverlayState extends State<CompanionPointerOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    widget.notifier.addListener(_onChange);
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onChange);
    _pulseController.dispose();
    super.dispose();
  }

  void _onChange() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final key = widget.notifier.pointerTarget;
    if (key == null) return const SizedBox.shrink();

    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, _) {
            // Resolve the target widget's position on screen dynamically.
            // This runs on every pulse animation tick, ensuring we start painting
            // the highlight ring the instant the target widget completes layout.
            final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
            if (renderBox == null || !renderBox.hasSize) return const SizedBox.shrink();

            final size = renderBox.size;
            final offset = renderBox.localToGlobal(Offset.zero);

            // Convert from global to local within the Stack.
            final stackBox = context.findRenderObject() as RenderBox?;
            final localOffset = stackBox != null
                ? stackBox.globalToLocal(offset)
                : offset;

            final centerX = localOffset.dx + size.width / 2;
            final centerY = localOffset.dy + size.height / 2;
            final radius = (size.width > size.height ? size.width : size.height) / 2 + 8;

            return CustomPaint(
              painter: _PulsePainter(
                center: Offset(centerX, centerY),
                radius: radius * _pulseAnimation.value,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PulsePainter extends CustomPainter {
  const _PulsePainter({required this.center, required this.radius});
  final Offset center;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kColorCompanion.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    canvas.drawCircle(center, radius, paint);

    // Inner filled glow
    final glowPaint = Paint()
      ..color = kColorCompanion.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, glowPaint);
  }

  @override
  bool shouldRepaint(_PulsePainter oldDelegate) =>
      oldDelegate.center != center || oldDelegate.radius != radius;
}
