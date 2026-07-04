/// Game Creation Platform
/// Project storage — manages the save directory on disk.
/// Uses path_provider to resolve the correct documents directory
/// on each supported platform.
library;

import 'dart:io';
import 'package:meta/meta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../logging/app_logger.dart';

final _log = AppLogger.named('Storage');

/// Manages the platform-specific directory where project files are stored.
///
/// Initialise once at startup by calling [ProjectStorage.init].
/// Access anywhere via [ProjectStorage.instance].
class ProjectStorage {
  ProjectStorage._();

  static ProjectStorage? _instance;
  static ProjectStorage get instance {
    assert(
      _instance != null,
      'ProjectStorage has not been initialised. Call ProjectStorage.init() first.',
    );
    return _instance!;
  }

  late Directory _rootDir;
  late Directory _projectsDir;
  late Directory _tempDir;

  /// The root directory for all platform data.
  Directory get rootDir => _rootDir;

  /// The directory where creator projects are saved.
  Directory get projectsDir => _projectsDir;

  /// Temporary workspace used during autosave / recovery.
  Directory get tempDir => _tempDir;

  /// Seed storage for unit tests with a mock directory.
  @visibleForTesting
  static void initMock(Directory root) {
    final storage = ProjectStorage._();
    storage._rootDir = root;
    storage._projectsDir = Directory(p.join(root.path, 'projects'));
    storage._tempDir = Directory(p.join(root.path, 'temp'));
    storage._rootDir.createSync(recursive: true);
    storage._projectsDir.createSync(recursive: true);
    storage._tempDir.createSync(recursive: true);
    _instance = storage;
  }

  static Future<ProjectStorage> init() async {
    if (_instance != null) return _instance!;

    final storage = ProjectStorage._();

    final documents = await getApplicationDocumentsDirectory();
    storage._rootDir = Directory(p.join(documents.path, 'GameCreationPlatform'));
    storage._projectsDir =
        Directory(p.join(storage._rootDir.path, 'projects'));
    storage._tempDir = Directory(p.join(storage._rootDir.path, 'temp'));

    await storage._rootDir.create(recursive: true);
    await storage._projectsDir.create(recursive: true);
    await storage._tempDir.create(recursive: true);

    _log.i(
      'Storage initialised',
      error: {'root': storage._rootDir.path},
    );

    _instance = storage;
    return storage;
  }

  /// Returns a [File] reference for a specific project by ID.
  File projectFile(String projectId) =>
      File(p.join(_projectsDir.path, '$projectId.gcp'));

  /// Returns all saved project files.
  Future<List<File>> listProjects() async {
    final entities = await _projectsDir.list().toList();
    return entities
        .whereType<File>()
        .where((f) => f.path.endsWith('.gcp'))
        .toList();
  }

  /// Deletes all temp files older than 24 hours.
  Future<void> cleanTemp() async {
    final cutoff = DateTime.now().subtract(const Duration(hours: 24));
    final entities = await _tempDir.list().toList();
    for (final entity in entities) {
      final stat = await entity.stat();
      if (stat.modified.isBefore(cutoff)) {
        await entity.delete(recursive: true);
      }
    }
    _log.d('Temp directory cleaned');
  }
}
