/// Game Creation Platform
/// Application routes — all named route paths are declared here.
library;

abstract class AppRoutes {
  // Root
  static const home = '/';

  // Creator Journey
  static const journey = '/journey';

  // Editor (scaffold for future milestones)
  static const editor = '/editor/:projectId';

  // Playground (scaffold for future milestones)
  static const playground = '/playground/:projectId';

  // Collections
  static const collections = '/collections';

  // Settings
  static const settings = '/settings';
}
