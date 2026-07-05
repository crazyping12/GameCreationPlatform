/// Game Creation Platform
/// go_router configuration — the single source of navigation truth.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/editor/editor_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/journey/journey_screen.dart';
import '../theme/app_tokens.dart';
import 'app_routes.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.journey,
      name: 'journey',
      builder: (context, state) => const JourneyScreen(),
    ),
    GoRoute(
      path: AppRoutes.editor,
      name: 'editor',
      builder: (context, state) {
        final projectId = state.pathParameters['projectId'] ?? 'default';
        return EditorScreen(projectId: projectId);
      },
    ),
    GoRoute(
      path: AppRoutes.playground,
      name: 'playground',
      builder: (context, state) =>
          const _PlaceholderScreen(label: 'Playground'),
    ),
    GoRoute(
      path: AppRoutes.collections,
      name: 'collections',
      builder: (context, state) =>
          const _PlaceholderScreen(label: 'Collections'),
    ),
    GoRoute(
      path: AppRoutes.settings,
      name: 'settings',
      builder: (context, state) =>
          const _PlaceholderScreen(label: 'Settings'),
    ),
  ],
);

// ---------------------------------------------------------------------------
// Placeholder screen — used for routes not yet implemented.
// Will be replaced milestone by milestone.
// ---------------------------------------------------------------------------

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(label)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.construction_rounded,
              size: 48,
              color: kColorPrimary,
            ),
            const SizedBox(height: kSpaceMD),
            Text(
              label,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: kSpaceSM),
            Text(
              'Coming in a future milestone.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
