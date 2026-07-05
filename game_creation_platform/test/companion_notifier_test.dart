import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/companion/companion_notifier.dart';

void main() {
  group('CompanionNotifier', () {
    late CompanionNotifier notifier;

    setUp(() {
      notifier = CompanionNotifier();
    });

    tearDown(() {
      notifier.dispose();
    });

    // --- Visibility ---

    group('visibility', () {
      test('defaults to visible', () {
        expect(notifier.visibility, equals(CompanionVisibility.visible));
      });

      test('setVisibility updates and notifies', () {
        bool notified = false;
        notifier.addListener(() => notified = true);

        notifier.setVisibility(CompanionVisibility.minimised);
        expect(notifier.visibility, equals(CompanionVisibility.minimised));
        expect(notified, isTrue);
      });

      test('setVisibility with same value does not notify', () {
        bool notified = false;
        notifier.addListener(() => notified = true);

        notifier.setVisibility(CompanionVisibility.visible);
        expect(notified, isFalse);
      });
    });

    // --- Context ---

    group('context', () {
      test('defaults to none', () {
        expect(notifier.context, equals(CompanionContext.none));
      });

      test('registerContext updates and clears dialogue', () {
        const entry = CompanionDialogueEntry(
          id: 'test',
          text: 'Hello',
        );
        notifier.enqueue(entry);
        expect(notifier.dialogueQueue, hasLength(1));

        notifier.registerContext(CompanionContext.editor);
        expect(notifier.context, equals(CompanionContext.editor));
        expect(notifier.dialogueQueue, isEmpty);
      });

      test('registerContext with same context does not notify or clear', () {
        notifier.registerContext(CompanionContext.none);
        notifier.enqueue(const CompanionDialogueEntry(id: 't', text: 'Hi'));
        expect(notifier.dialogueQueue, hasLength(1));

        bool notified = false;
        notifier.addListener(() => notified = true);

        notifier.registerContext(CompanionContext.none);
        expect(notified, isFalse);
        expect(notifier.dialogueQueue, hasLength(1));
      });
    });

    // --- Dialogue queue ---

    group('dialogue queue', () {
      test('enqueue adds entry to queue', () {
        const entry = CompanionDialogueEntry(
          id: 'intro',
          text: 'Welcome, Creator!',
          emotion: CompanionEmotion.happy,
        );

        notifier.enqueue(entry);

        expect(notifier.dialogueQueue, hasLength(1));
        expect(notifier.currentDialogue?.id, equals('intro'));
        expect(notifier.currentDialogue?.text, equals('Welcome, Creator!'));
        expect(notifier.currentDialogue?.emotion, equals(CompanionEmotion.happy));
      });

      test('enqueue multiple entries creates FIFO queue', () {
        notifier.enqueue(const CompanionDialogueEntry(id: 'a', text: 'First'));
        notifier.enqueue(const CompanionDialogueEntry(id: 'b', text: 'Second'));
        notifier.enqueue(const CompanionDialogueEntry(id: 'c', text: 'Third'));

        expect(notifier.dialogueQueue, hasLength(3));
        expect(notifier.currentDialogue?.id, equals('a'));
      });

      test('dismissCurrent removes first entry and advances', () {
        notifier.enqueue(const CompanionDialogueEntry(id: 'a', text: 'First'));
        notifier.enqueue(const CompanionDialogueEntry(id: 'b', text: 'Second'));

        notifier.dismissCurrent();

        expect(notifier.dialogueQueue, hasLength(1));
        expect(notifier.currentDialogue?.id, equals('b'));
      });

      test('dismissCurrent on empty queue is a no-op', () {
        expect(() => notifier.dismissCurrent(), returnsNormally);
        expect(notifier.dialogueQueue, isEmpty);
      });

      test('dismiss last entry leaves queue empty', () {
        notifier.enqueue(const CompanionDialogueEntry(id: 'only', text: 'Solo'));
        notifier.dismissCurrent();

        expect(notifier.dialogueQueue, isEmpty);
        expect(notifier.currentDialogue, isNull);
      });
    });

    // --- Emotion ---

    group('emotion', () {
      test('defaults to neutral when no dialogue', () {
        expect(notifier.currentEmotion, equals(CompanionEmotion.neutral));
      });

      test('reflects current dialogue emotion', () {
        notifier.enqueue(
          const CompanionDialogueEntry(
            id: 'e',
            text: 'Nice!',
            emotion: CompanionEmotion.celebrating,
          ),
        );
        expect(notifier.currentEmotion, equals(CompanionEmotion.celebrating));
      });

      test('returns to neutral after dismissing emotional dialogue', () {
        notifier.enqueue(
          const CompanionDialogueEntry(
            id: 'e',
            text: 'Wow',
            emotion: CompanionEmotion.excited,
          ),
        );
        notifier.dismissCurrent();
        expect(notifier.currentEmotion, equals(CompanionEmotion.neutral));
      });
    });

    // --- Pointer target ---

    group('pointer target', () {
      test('null when no dialogue', () {
        expect(notifier.pointerTarget, isNull);
      });

      test('exposes current dialogue pointer key', () {
        final key = GlobalKey();
        notifier.enqueue(
          CompanionDialogueEntry(
            id: 'p',
            text: 'Look here',
            pointAtKey: key,
          ),
        );
        expect(notifier.pointerTarget, equals(key));
      });

      test('clears pointer after dismiss', () {
        final key = GlobalKey();
        notifier.enqueue(
          CompanionDialogueEntry(
            id: 'p',
            text: 'Look here',
            pointAtKey: key,
          ),
        );
        notifier.dismissCurrent();
        expect(notifier.pointerTarget, isNull);
      });
    });

    // --- Auto-dismiss ---

    test('autoDismissAfter is preserved on entry but not auto-executed by notifier', () {
      notifier.enqueue(
        const CompanionDialogueEntry(
          id: 'auto',
          text: 'Goes away',
          autoDismissAfter: Duration(seconds: 3),
        ),
      );
      expect(
        notifier.currentDialogue?.autoDismissAfter,
        equals(const Duration(seconds: 3)),
      );
      // The notifier doesn't auto-dismiss; that's the widget's responsibility.
      expect(notifier.dialogueQueue, hasLength(1));
    });
  });
}
