/// Game Creation Platform
/// Companion speech bubble widget.
library;

import 'package:flutter/material.dart';
import '../core/theme/app_tokens.dart';
import 'companion_notifier.dart';

/// A speech bubble that displays the Companion's current dialogue.
/// Animates in when dialogue is available and out when dismissed.
class CompanionSpeechBubble extends StatelessWidget {
  const CompanionSpeechBubble({
    required this.entry,
    required this.onDismiss,
    super.key,
  });

  final CompanionDialogueEntry entry;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onDismiss,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 260),
        padding: const EdgeInsets.symmetric(
          horizontal: kSpaceMD,
          vertical: kSpaceSM + kSpaceXS,
        ),
        decoration: BoxDecoration(
          color: kColorSurfaceElevated,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(kRadiusLG),
            topRight: Radius.circular(kRadiusLG),
            bottomRight: Radius.circular(kRadiusLG),
            bottomLeft: Radius.circular(kSpaceXS),
          ),
          border: Border.all(
            color: kColorCompanion.withValues(alpha: 0.4),
            width: 1.5,
          ),
          boxShadow: kShadowMD,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              entry.text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kColorTextPrimary,
                    height: 1.4,
                  ),
            ),
            const SizedBox(height: kSpaceXS),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Tap to continue',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: kColorCompanion,
                      ),
                ),
                const SizedBox(width: kSpaceXS),
                const Icon(
                  Icons.touch_app_rounded,
                  size: 14,
                  color: kColorCompanion,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
