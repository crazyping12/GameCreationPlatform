/// Game Creation Platform
/// CompanionProvider — makes the [CompanionNotifier] available throughout
/// the widget tree via InheritedWidget.
library;

import 'package:flutter/widgets.dart';
import 'companion_notifier.dart';

/// Provides [CompanionNotifier] to all descendant widgets.
///
/// Wrap the root widget with this provider. Access via
/// [CompanionProvider.of(context)].
class CompanionProvider extends InheritedNotifier<CompanionNotifier> {
  const CompanionProvider({
    required CompanionNotifier notifier,
    required super.child,
    super.key,
  }) : super(notifier: notifier);

  /// Returns the nearest [CompanionNotifier] ancestor.
  static CompanionNotifier of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<CompanionProvider>();
    assert(
      provider != null,
      'CompanionProvider not found in the widget tree. '
      'Wrap your app root with CompanionProvider.',
    );
    return provider!.notifier!;
  }

  /// Returns the nearest [CompanionNotifier] without listening to changes.
  static CompanionNotifier read(BuildContext context) {
    final provider = context
        .getInheritedWidgetOfExactType<CompanionProvider>();
    assert(
      provider != null,
      'CompanionProvider not found in the widget tree.',
    );
    return provider!.notifier!;
  }
}
