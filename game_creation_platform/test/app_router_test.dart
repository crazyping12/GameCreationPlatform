import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/core/navigation/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Verifies route resolution by rendering a widget tagged with the route's
/// path-derived Key, then asserting that Key is present in the tree. This
/// avoids depending on internal go_router APIs (which change between majors).
Future<void> expectRouteRenders(
  WidgetTester tester,
  String initialLocation, {
  required String expectedKey,
}) async {
  final testRouter = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const SizedBox(key: ValueKey('home')),
      ),
      GoRoute(
        path: AppRoutes.journey,
        builder: (context, state) => const SizedBox(key: ValueKey('journey')),
      ),
      GoRoute(
        path: AppRoutes.editor,
        builder: (context, GoRouterState state) {
          final projectId = state.pathParameters['projectId'] ?? 'default';
          return SizedBox(key: ValueKey('editor_$projectId'));
        },
      ),
      GoRoute(
        path: AppRoutes.playground,
        builder: (context, state) =>
            const SizedBox(key: ValueKey('playground_placeholder')),
      ),
      GoRoute(
        path: AppRoutes.collections,
        builder: (context, state) =>
            const SizedBox(key: ValueKey('collections_placeholder')),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) =>
            const SizedBox(key: ValueKey('settings_placeholder')),
      ),
    ],
  );

  await tester.pumpWidget(MaterialApp.router(routerConfig: testRouter));
  await tester.pumpAndSettle();

  expect(find.byKey(ValueKey(expectedKey)), findsOneWidget);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  group('AppRoutes constants', () {
    test('all expected routes are defined', () {
      expect(AppRoutes.home, equals('/'));
      expect(AppRoutes.journey, equals('/journey'));
      expect(AppRoutes.editor, equals('/editor/:projectId'));
      expect(AppRoutes.playground, equals('/playground/:projectId'));
      expect(AppRoutes.collections, equals('/collections'));
      expect(AppRoutes.settings, equals('/settings'));
    });
  });

  group('Router resolution', () {
    testWidgets('home route resolves', (tester) async {
      await expectRouteRenders(
        tester,
        '/',
        expectedKey: 'home',
      );
    });

    testWidgets('journey route resolves', (tester) async {
      await expectRouteRenders(
        tester,
        '/journey',
        expectedKey: 'journey',
      );
    });

    testWidgets('editor route with projectId resolves', (tester) async {
      await expectRouteRenders(
        tester,
        '/editor/my_project',
        expectedKey: 'editor_my_project',
      );
    });

    testWidgets('placeholder routes resolve (playground, collections, settings)', (tester) async {
      await expectRouteRenders(
        tester,
        '/playground/test_id',
        expectedKey: 'playground_placeholder',
      );
      await expectRouteRenders(
        tester,
        '/collections',
        expectedKey: 'collections_placeholder',
      );
      await expectRouteRenders(
        tester,
        '/settings',
        expectedKey: 'settings_placeholder',
      );
    });
  });
}
