/// Game Creation Platform
/// Companion widget — renders the Companion character on screen.
///
/// In Milestone 1 the Companion is "silent" — it renders as an animated
/// floating character with no dialogue. Dialogue, pointer, and full context
/// awareness are activated in Milestones 4 and 9.
library;

import 'package:flutter/material.dart';
import '../core/theme/app_tokens.dart';
import 'companion_notifier.dart';
import 'companion_speech_bubble.dart';

/// The Companion overlay widget. Place this inside a [Stack] that covers
/// the full screen so it can position itself freely.
class CompanionWidget extends StatefulWidget {
  const CompanionWidget({required this.notifier, super.key});

  final CompanionNotifier notifier;

  @override
  State<CompanionWidget> createState() => _CompanionWidgetState();
}

class _CompanionWidgetState extends State<CompanionWidget>
    with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final Animation<double> _floatAnimation;
  late final AnimationController _entryController;
  late final Animation<double> _entryAnimation;

  @override
  void initState() {
    super.initState();

    // Gentle floating idle animation.
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: 0, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // Entry animation — scales and fades in on first appearance.
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _entryAnimation = CurvedAnimation(
      parent: _entryController,
      curve: Curves.elasticOut,
    );

    widget.notifier.addListener(_onNotifierChanged);
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onNotifierChanged);
    _floatController.dispose();
    _entryController.dispose();
    super.dispose();
  }

  void _onNotifierChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final notifier = widget.notifier;

    if (notifier.visibility == CompanionVisibility.hidden) {
      return const SizedBox.shrink();
    }

    return Positioned(
      bottom: 24,
      right: 24,
      child: ScaleTransition(
        scale: _entryAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Speech bubble (shown only when dialogue is present)
            if (notifier.currentDialogue != null) ...[
              CompanionSpeechBubble(
                entry: notifier.currentDialogue!,
                onDismiss: notifier.dismissCurrent,
              ),
              const SizedBox(height: kSpaceSM),
            ],

            // Companion character body
            AnimatedBuilder(
              animation: _floatAnimation,
              builder: (context, child) => Transform.translate(
                offset: Offset(0, -_floatAnimation.value),
                child: child,
              ),
              child: GestureDetector(
                onTap: () {
                  if (notifier.visibility == CompanionVisibility.minimised) {
                    notifier.setVisibility(CompanionVisibility.visible);
                  }
                },
                child: _CompanionCharacter(
                  emotion: notifier.currentEmotion,
                  minimised:
                      notifier.visibility == CompanionVisibility.minimised,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Character renderer
// ---------------------------------------------------------------------------

class _CompanionCharacter extends StatelessWidget {
  const _CompanionCharacter({
    required this.emotion,
    required this.minimised,
  });

  final CompanionEmotion emotion;
  final bool minimised;

  @override
  Widget build(BuildContext context) {
    final size = minimised ? 48.0 : 80.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [kColorCompanion, Color(0xFF00A8A4)],
          center: Alignment(-0.3, -0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: kColorCompanion.withValues(alpha: 0.45),
            blurRadius: minimised ? 12 : 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          _emojiForEmotion(emotion),
          style: TextStyle(fontSize: minimised ? 22 : 38),
        ),
      ),
    );
  }

  String _emojiForEmotion(CompanionEmotion emotion) {
    return switch (emotion) {
      CompanionEmotion.happy => '😊',
      CompanionEmotion.excited => '🤩',
      CompanionEmotion.thinking => '🤔',
      CompanionEmotion.encouraging => '💪',
      CompanionEmotion.celebrating => '🎉',
      CompanionEmotion.curious => '👀',
      CompanionEmotion.neutral => '✨',
    };
  }
}
