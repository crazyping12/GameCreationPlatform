import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/main.dart';

void main() {
  testWidgets('App smoke test — GameCreationApp builds without error',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GameCreationApp());
    // Verify the app renders without throwing.
    expect(find.byType(GameCreationApp), findsOneWidget);
  });
}
