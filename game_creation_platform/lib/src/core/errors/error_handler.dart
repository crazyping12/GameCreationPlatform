/// Game Creation Platform
/// Global error handling — catches Flutter framework errors and
/// unhandled async errors before they crash the application.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../logging/app_logger.dart';

final _log = AppLogger.named('ErrorHandler');

/// Installs global error handlers for Flutter framework and Dart isolate errors.
void installErrorHandlers() {
  // Catch widget build errors globally.
  ErrorWidget.builder = (FlutterErrorDetails details) {
    _log.e('Widget build error', error: details.exception);
    if (kDebugMode) return ErrorWidget(details.exception);
    return const _FriendlyErrorWidget();
  };

  // Catch Flutter widget / rendering errors.
  FlutterError.onError = (FlutterErrorDetails details) {
    _log.e(
      'Flutter framework error',
      error: details.exception,
      stackTrace: details.stack,
    );
    if (kReleaseMode) {
      // In release mode silently log; do not surface to user.
      return;
    }
    // In debug mode, rethrow so the red screen still shows.
    FlutterError.presentError(details);
  };

  // Catch errors outside of Flutter (e.g. async gaps).
  PlatformDispatcher.instance.onError = (error, stack) {
    _log.e('Unhandled platform error', error: error, stackTrace: stack);
    return true; // Mark as handled to suppress crash.
  };
}

/// A widget wrapper that scopes the child widget.
class AppErrorBoundary extends StatelessWidget {
  const AppErrorBoundary({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child;
  }
}

class _FriendlyErrorWidget extends StatelessWidget {
  const _FriendlyErrorWidget();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sentiment_dissatisfied_rounded, size: 64),
            SizedBox(height: 16),
            Text(
              'Something went wrong.',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 8),
            Text('Please restart the app and try again.'),
          ],
        ),
      ),
    );
  }
}
