/// Game Creation Platform
/// Logging service — wraps the logger package with named loggers.
library;

import 'package:logger/logger.dart';

class AppLogger {
  AppLogger._();

  static final Logger _root = Logger(
    printer: PrettyPrinter(
      methodCount: 1,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
    ),
  );

  static Logger get root => _root;

  /// Returns a named logger for a specific subsystem.
  static Logger named(String name) => Logger(
        printer: PrettyPrinter(
          methodCount: 1,
          errorMethodCount: 8,
          lineLength: 120,
          colors: true,
          printEmojis: true,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        ),
        output: _PrefixedOutput(name),
      );
}

class _PrefixedOutput extends LogOutput {
  _PrefixedOutput(this.prefix);
  final String prefix;

  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      // ignore: avoid_print
      print('[$prefix] $line');
    }
  }
}
