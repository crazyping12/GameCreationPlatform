/// Game Creation Platform
/// JourneyProvider makes the [JourneyNotifier] available throughout
/// the widget tree via InheritedNotifier.
library;

import 'package:flutter/widgets.dart';
import 'journey_notifier.dart';

/// Provides [JourneyNotifier] to all descendant widgets.
class JourneyProvider extends InheritedNotifier<JourneyNotifier> {
  const JourneyProvider({
    required JourneyNotifier notifier,
    required super.child,
    super.key,
  }) : super(notifier: notifier);

  /// Returns the nearest [JourneyNotifier] ancestor and registers a dependency listener.
  static JourneyNotifier of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<JourneyProvider>();
    assert(
      provider != null,
      'JourneyProvider not found in the widget tree. '
      'Wrap your app root with JourneyProvider.',
    );
    return provider!.notifier!;
  }

  /// Returns the nearest [JourneyNotifier] without listening to changes.
  static JourneyNotifier read(BuildContext context) {
    final provider = context
        .getInheritedWidgetOfExactType<JourneyProvider>();
    assert(
      provider != null,
      'JourneyProvider not found in the widget tree.',
    );
    return provider!.notifier!;
  }
}
