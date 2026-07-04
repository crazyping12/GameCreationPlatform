/// Game Creation Platform
/// Journey screen — displays the Creator Journey mission selector, locks,
/// unlocks, progress tracking, and restart triggers.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../companion/companion_notifier.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/errors/platform_scaffold.dart';
import 'state/journey_notifier.dart';
import 'state/journey_provider.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final journeyNotifier = JourneyProvider.of(context);
    final missions = journeyNotifier.missions;
    final completedCount = missions.where((m) => m.completed).length;
    final totalCount = missions.length;
    final progressFraction = totalCount > 0 ? completedCount / totalCount : 0.0;

    return PlatformScaffold(
      companionContext: CompanionContext.journey,
      backgroundColor: kColorBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
        ),
        title: Text(
          'Creator Journey'.toUpperCase(),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
        ),
        backgroundColor: kColorBackground,
        elevation: 0,
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.restart_alt_rounded, size: 18),
            label: const Text('Reset Progress', style: TextStyle(fontSize: 12)),
            onPressed: () => journeyNotifier.resetProgress(),
          ),
          const SizedBox(width: kSpaceSM),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kSpaceLG, vertical: kSpaceSM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chapter header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(kSpaceLG),
                decoration: BoxDecoration(
                  color: kColorSurface,
                  borderRadius: BorderRadius.circular(kRadiusXL),
                  border: Border.all(color: kColorBorder),
                  boxShadow: kShadowMD,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: kSpaceSM,
                            vertical: kSpaceXS,
                          ),
                          decoration: BoxDecoration(
                            color: kColorPrimary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(kRadiusFull),
                          ),
                          child: Text(
                            'CHAPTER 1',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: kColorPrimaryLight,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.1,
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: kSpaceMD),
                    Text(
                      'Your First Game',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: kColorTextPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: kSpaceXS),
                    Text(
                      'Learn the building blocks of every game you will ever create.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: kColorTextSecondary,
                          ),
                    ),
                    const SizedBox(height: kSpaceLG),
                    // Progress bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(kRadiusFull),
                      child: LinearProgressIndicator(
                        value: progressFraction,
                        backgroundColor: kColorBorder,
                        valueColor: const AlwaysStoppedAnimation(kColorPrimary),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: kSpaceSM),
                    Text(
                      '$completedCount of $totalCount missions complete',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: kColorTextMuted,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: kSpaceXL),

              Text(
                'MISSIONS',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: kColorTextMuted,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
              ),

              const SizedBox(height: kSpaceMD),

              // Mission list
              Expanded(
                child: ListView.separated(
                  itemCount: totalCount,
                  separatorBuilder: (_, _) => const SizedBox(height: kSpaceMD),
                  itemBuilder: (context, index) {
                    final mission = missions[index];
                    return _MissionTile(
                      mission: mission,
                      index: index,
                      onTap: () {
                        if (mission.unlocked) {
                          journeyNotifier.startMission(mission.id);
                          context.go('/editor/journey_project_${mission.id}');
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MissionTile extends StatelessWidget {
  const _MissionTile({
    required this.mission,
    required this.index,
    required this.onTap,
  });

  final MissionModel mission;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locked = !mission.unlocked;

    return Container(
      decoration: BoxDecoration(
        color: locked ? kColorSurface.withValues(alpha: 0.4) : kColorSurface,
        borderRadius: BorderRadius.circular(kRadiusLG),
        border: Border.all(
          color: locked
              ? kColorBorder.withValues(alpha: 0.4)
              : (mission.completed ? kColorSuccess.withValues(alpha: 0.4) : kColorBorder),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(kRadiusLG),
        child: InkWell(
          onTap: locked ? null : onTap,
          borderRadius: BorderRadius.circular(kRadiusLG),
          child: Padding(
            padding: const EdgeInsets.all(kSpaceMD),
            child: Row(
              children: [
                // Status icon circle
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: locked
                        ? kColorBorder.withValues(alpha: 0.3)
                        : (mission.completed
                            ? kColorSuccess.withValues(alpha: 0.15)
                            : kColorPrimary.withValues(alpha: 0.15)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    locked
                        ? Icons.lock_rounded
                        : (mission.completed ? Icons.check_circle_rounded : Icons.play_arrow_rounded),
                    color: locked
                        ? kColorTextMuted
                        : (mission.completed ? kColorSuccess : kColorPrimaryLight),
                    size: locked ? 18 : 24,
                  ),
                ),
                const SizedBox(width: kSpaceMD),
                // Title and description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mission.title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: locked
                                  ? kColorTextMuted
                                  : kColorTextPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        locked
                            ? 'Complete the previous mission to unlock.'
                            : mission.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: locked ? kColorTextMuted.withValues(alpha: 0.6) : kColorTextSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: kSpaceMD),
                // Arrow or lock indicator on right edge
                Icon(
                  locked ? Icons.lock_outline_rounded : Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: locked ? kColorTextMuted : kColorTextMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
