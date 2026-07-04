/// Game Creation Platform
/// Home screen — the first thing creators see when they open the platform.
///
/// In Milestone 1 this serves as the verified launch screen and also
/// hosts the Flame boundary prototype to validate the GameWidget integration.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../companion/companion_notifier.dart';
import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/errors/platform_scaffold.dart';
import '../../game/flame_boundary_prototype.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScaffold(
      companionContext: CompanionContext.home,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(kSpaceLG),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: kSpace2XL),
              const _SectionLabel('Creator Journey'),
              const SizedBox(height: kSpaceMD),
              const _JourneyCard(),
              const SizedBox(height: kSpaceXL),
              const _SectionLabel('Engine Prototype'),
              const SizedBox(height: kSpaceSM),
              const _PrototypeNote(),
              const SizedBox(height: kSpaceMD),
              const FlameBoundaryPrototype(),
              const SizedBox(height: kSpaceXL),
              const _QuickAccessGrid(),
              const SizedBox(height: kSpace3XL),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kColorPrimary, kColorPrimaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(kRadiusMD),
                boxShadow: kShadowGlow,
              ),
              child: const Icon(
                Icons.videogame_asset_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: kSpaceMD),
            Text(
              'Game Creation Platform',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: kSpaceLG),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [kColorPrimary, kColorAccent],
          ).createShader(bounds),
          child: Text(
            'Hello, Creator!',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                ),
          ),
        ),
        const SizedBox(height: kSpaceSM),
        Text(
          'Your creative adventure begins here.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: kColorTextSecondary,
              ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Section label
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: kColorTextMuted,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Journey card
// ---------------------------------------------------------------------------

class _JourneyCard extends StatelessWidget {
  const _JourneyCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(AppRoutes.journey),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(kSpaceLG),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              kColorPrimary.withValues(alpha: 0.85),
              kColorPrimaryDark.withValues(alpha: 0.95),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(kRadiusXL),
          boxShadow: kShadowGlow,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Creator Journey',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: kSpaceXS),
                  Text(
                    'Learn to create games through guided adventures.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                  ),
                  const SizedBox(height: kSpaceMD),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kSpaceMD,
                      vertical: kSpaceXS,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(kRadiusFull),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.play_arrow_rounded,
                          size: 16,
                          color: Colors.white,
                        ),
                        const SizedBox(width: kSpaceXS),
                        Text(
                          'Begin Journey',
                          style:
                              Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: kSpaceMD),
            const Text('🗺️', style: TextStyle(fontSize: 56)),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Prototype note
// ---------------------------------------------------------------------------

class _PrototypeNote extends StatelessWidget {
  const _PrototypeNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: kSpaceMD,
        vertical: kSpaceSM,
      ),
      decoration: BoxDecoration(
        color: kColorSurface,
        borderRadius: BorderRadius.circular(kRadiusMD),
        border: Border.all(color: kColorBorder),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded,
              size: 16, color: kColorCompanion),
          const SizedBox(width: kSpaceSM),
          Expanded(
            child: Text(
              'Milestone 1 — Flutter + Flame boundary prototype. '
              'Proves rendering and input co-exist correctly.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Quick access grid
// ---------------------------------------------------------------------------

class _QuickAccessGrid extends StatelessWidget {
  const _QuickAccessGrid();

  @override
  Widget build(BuildContext ctx) {
    final items = [
      _QuickItem(
        icon: Icons.edit_rounded,
        label: 'Editor Sandbox',
        color: kColorPrimaryLight,
        onTap: () => ctx.go('/editor/sandbox_project'),
      ),
      _QuickItem(
        icon: Icons.grid_view_rounded,
        label: 'Collections',
        color: kColorGold,
        onTap: () => ctx.go(AppRoutes.collections),
      ),
      _QuickItem(
        icon: Icons.settings_rounded,
        label: 'Settings',
        color: kColorTextMuted,
        onTap: () => ctx.go(AppRoutes.settings),
      ),
    ];

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: kSpaceMD,
      mainAxisSpacing: kSpaceMD,
      childAspectRatio: 2.2,
      children: items.map((item) => _QuickTile(item: item)).toList(),
    );
  }
}

class _QuickItem {
  const _QuickItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.item});
  final _QuickItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: kColorSurface,
          borderRadius: BorderRadius.circular(kRadiusLG),
          border: Border.all(color: kColorBorder),
        ),
        padding: const EdgeInsets.all(kSpaceMD),
        child: Row(
          children: [
            Icon(item.icon, color: item.color, size: 22),
            const SizedBox(width: kSpaceSM),
            Expanded(
              child: Text(
                item.label,
                style: Theme.of(context).textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
