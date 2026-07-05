/// Game Creation Platform
/// Application entry point.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'src/companion/companion_notifier.dart';
import 'src/companion/companion_provider.dart';
import 'src/core/errors/error_handler.dart';
import 'src/core/localization/app_localization.dart';
import 'src/core/logging/app_logger.dart';
import 'src/core/navigation/app_router.dart';
import 'src/core/settings/app_settings.dart';
import 'src/core/storage/project_storage.dart';
import 'src/core/theme/app_theme.dart';
import 'src/features/journey/state/journey_notifier.dart';
import 'src/features/journey/state/journey_provider.dart';

final _log = AppLogger.named('Main');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Install global error handlers before anything else runs.
  installErrorHandlers();

  // Set preferred orientations.
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
    DeviceOrientation.portraitUp,
  ]);

  // Initialise core services.
  await AppSettings.init();
  await ProjectStorage.init();

  _log.i('Game Creation Platform starting — Milestones 1–3 complete, Milestone 4 in progress');

  runApp(const GameCreationApp());
}

class GameCreationApp extends StatefulWidget {
  const GameCreationApp({super.key});

  @override
  State<GameCreationApp> createState() => _GameCreationAppState();
}

class _GameCreationAppState extends State<GameCreationApp> {
  final _companionNotifier = CompanionNotifier();
  final _journeyNotifier = JourneyNotifier();

  @override
  void dispose() {
    _companionNotifier.dispose();
    _journeyNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompanionProvider(
      notifier: _companionNotifier,
      child: JourneyProvider(
        notifier: _journeyNotifier,
        child: MaterialApp.router(
          title: 'Game Creation Platform',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,
          routerConfig: appRouter,
          supportedLocales: kSupportedLocales,
          localizationsDelegates: kLocalizationDelegates,
          localeResolutionCallback: localeResolutionCallback,
          builder: (context, child) => AppErrorBoundary(
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
