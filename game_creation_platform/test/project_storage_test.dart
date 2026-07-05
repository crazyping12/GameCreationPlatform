import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:game_creation_platform/src/core/storage/project_storage.dart';

void main() {
  group('ProjectStorage', () {
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('gcp_storage_test');
      ProjectStorage.initMock(tempDir);
    });

    tearDown(() {
      try {
        tempDir.deleteSync(recursive: true);
      } catch (_) {
        // Ignore cleanup failures.
      }
    });

    test('instance is accessible after initMock', () {
      expect(ProjectStorage.instance, isNotNull);
    });

    test('directories are created on init', () {
      final storage = ProjectStorage.instance;
      expect(storage.rootDir.existsSync(), isTrue);
      expect(storage.projectsDir.existsSync(), isTrue);
      expect(storage.tempDir.existsSync(), isTrue);
    });

    test('projectsDir is nested under rootDir', () {
      final storage = ProjectStorage.instance;
      expect(
        storage.projectsDir.path.startsWith(storage.rootDir.path),
        isTrue,
      );
    });

    test('projectFile returns correct path with .gcp extension', () {
      final file = ProjectStorage.instance.projectFile('my_project');
      expect(file.path, endsWith('my_project.gcp'));
      expect(
        file.path,
        contains('projects'),
        reason: 'Project files should be in the projects directory',
      );
    });

    test('projectFile with different IDs returns different paths', () {
      final fileA = ProjectStorage.instance.projectFile('alpha');
      final fileB = ProjectStorage.instance.projectFile('beta');
      expect(fileA.path, isNot(equals(fileB.path)));
    });

    test('listProjects returns empty list when no files saved', () async {
      final projects = await ProjectStorage.instance.listProjects();
      expect(projects, isEmpty);
    });

    test('listProjects finds .gcp files and ignores others', () async {
      // Create a .gcp file.
      final gcpFile = ProjectStorage.instance.projectFile('test_proj');
      gcpFile.writeAsStringSync('{"id":"test_proj"}');

      // Create a non-.gcp file that should be ignored.
      final junkFile = File(
        '${ProjectStorage.instance.projectsDir.path}/readme.txt',
      );
      junkFile.writeAsStringSync('not a project');

      final projects = await ProjectStorage.instance.listProjects();
      expect(projects, hasLength(1));
      expect(projects.first.path, endsWith('test_proj.gcp'));
    });

    test('initMock resets instance if called again', () {
      final firstInstance = ProjectStorage.instance;
      final newTempDir = Directory.systemTemp.createTempSync('gcp_storage_reset');
      try {
        ProjectStorage.initMock(newTempDir);
        final secondInstance = ProjectStorage.instance;
        // initMock builds a fresh singleton each call (it does not mutate the
        // previous instance), so the references differ.
        expect(identical(firstInstance, secondInstance), isFalse);
        // But the current instance now points at the new root.
        expect(
          secondInstance.rootDir.path,
          equals(newTempDir.path),
        );
      } finally {
        try {
          newTempDir.deleteSync(recursive: true);
        } catch (_) {}
      }
    });
  });
}
