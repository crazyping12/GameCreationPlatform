import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/core/errors/error_handler.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('installErrorHandlers', () {
    test('can be called without throwing', () {
      // installErrorHandlers replaces global error handlers.
      // Calling it should never throw, even if called multiple times.
      expect(installErrorHandlers, returnsNormally);
    });

    test('can be called multiple times (idempotent)', () {
      expect(() {
        installErrorHandlers();
        installErrorHandlers();
      }, returnsNormally);
    });
  });

  group('AppErrorBoundary', () {
    testWidgets('passes child through unchanged', (tester) async {
      const child = Text('Hello, Creator!');
      await tester.pumpWidget(
        const MaterialApp(
          home: AppErrorBoundary(child: child),
        ),
      );
      expect(find.text('Hello, Creator!'), findsOneWidget);
    });

    testWidgets('renders correctly inside a Scaffold', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppErrorBoundary(
              child: Center(child: Text('Safe content')),
            ),
          ),
        ),
      );
      expect(find.text('Safe content'), findsOneWidget);
    });
  });
}
