import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/main.dart';
import 'package:game_creation_platform/src/companion/companion_widget.dart';
import 'package:game_creation_platform/src/companion/companion_speech_bubble.dart';
import 'package:game_creation_platform/src/companion/companion_notifier.dart';
import 'package:game_creation_platform/src/core/errors/platform_scaffold.dart';
import 'package:game_creation_platform/src/core/storage/project_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    final tempDir = Directory.systemTemp.createTempSync('gcp_test');
    ProjectStorage.initMock(tempDir);
  });

  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.implicitView?.physicalSize = const Size(1280, 800);
    binding.platformDispatcher.implicitView?.devicePixelRatio = 1.0;
  });

  Future<void> pumpForTime(WidgetTester tester, Duration duration) async {
    final endTime = tester.binding.clock.now().add(duration);
    while (tester.binding.clock.now().isBefore(endTime)) {
      await tester.pump(const Duration(milliseconds: 16));
      await tester.idle();
    }
  }

  testWidgets('Companion dialogue displays when starting Mission 1',
      (WidgetTester tester) async {
    // Build our app.
    await tester.pumpWidget(const GameCreationApp());
    await pumpForTime(tester, const Duration(milliseconds: 500));

    // Verify we are on Home Screen first.
    expect(find.text('Begin Journey'), findsOneWidget);

    // Tap Creator Journey to navigate.
    await tester.tap(find.text('Begin Journey'));
    await pumpForTime(tester, const Duration(milliseconds: 1000));

    // Verify we are on Journey Screen.
    expect(find.text('MISSIONS'), findsOneWidget);
    expect(find.text('Place Your Hero'), findsOneWidget);

    // Tap the first mission to start it and load the project using runAsync to support File I/O.
    await tester.runAsync(() async {
      await tester.tap(find.text('Place Your Hero'));
      await pumpForTime(tester, const Duration(milliseconds: 1500));
    });

    // Verify we are on the Editor Screen.
    final editorTextWidgets = find.byType(Text).evaluate().map((el) => (el.widget as Text).data).toList();
    print('FOUND EDITOR TEXT WIDGETS: $editorTextWidgets');

    expect(find.text('Mission 1: Placing the Hero'), findsOneWidget);

    // Now let's check if the Companion dialogue is visible.
    // The introductory text contains: "Welcome, Creator! 👋 Let's place our hero Fox onto the canvas..."
    expect(find.byType(CompanionSpeechBubble), findsOneWidget);
    expect(find.textContaining('Welcome, Creator!'), findsOneWidget);
  });
}
