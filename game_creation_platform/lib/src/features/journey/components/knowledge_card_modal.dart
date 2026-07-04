/// Game Creation Platform
/// KnowledgeCardModal displays a visually rich card celebrating unlocked concepts.
library;

import 'package:flutter/material.dart';
import '../../../../src/core/theme/app_tokens.dart';

class KnowledgeCardModal extends StatelessWidget {
  const KnowledgeCardModal({
    required this.title,
    required this.content,
    required this.emoji,
    required this.onDismiss,
    super.key,
  });

  final String title;
  final String content;
  final String emoji;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: kSpace2XL, vertical: kSpaceXL),
      child: Center(
        child: Container(
          width: 420,
          decoration: BoxDecoration(
            color: kColorSurface,
            borderRadius: BorderRadius.circular(kRadiusXL),
            border: Border.all(color: kColorGold.withValues(alpha: 0.5), width: 1.5),
            boxShadow: kShadowGlow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Gold banner overlay
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: kSpaceMD),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [kColorGold, kColorWarning],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(kRadiusXL - 1.5),
                    topRight: Radius.circular(kRadiusXL - 1.5),
                  ),
                ),
                child: Center(
                  child: Text(
                    'KNOWLEDGE CARD UNLOCKED'.toUpperCase(),
                    style: const TextStyle(
                      color: kColorBackground,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(kSpaceLG),
                child: Column(
                  children: [
                    // Giant emoji container
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: kColorSurfaceElevated,
                        shape: BoxShape.circle,
                        border: Border.all(color: kColorGold.withValues(alpha: 0.3), width: 2),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        emoji,
                        style: const TextStyle(fontSize: 44),
                      ),
                    ),
                    const SizedBox(height: kSpaceMD),
                    // Title
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: kColorTextPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: kSpaceSM),
                    const Divider(color: kColorBorder),
                    const SizedBox(height: kSpaceSM),
                    // Content body
                    Text(
                      content,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: kColorTextSecondary,
                            height: 1.5,
                          ),
                    ),
                    const SizedBox(height: kSpaceLG),
                    // Action button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kColorPrimary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(kRadiusMD),
                          ),
                          elevation: 4,
                        ),
                        onPressed: onDismiss,
                        child: Text(
                          'AWESOME!'.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
