/// Game Creation Platform
/// ObjectLibraryDrawer displays templates that creators can place in the scene.
library;

import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../game/models/brain_model.dart';
import '../../../game/models/object_model.dart';
import '../state/editor_notifier.dart';

class LibraryItem {
  const LibraryItem({
    required this.name,
    required this.type,
    required this.emoji,
  });

  final String name;
  final String type;
  final String emoji;
}

class ObjectLibraryDrawer extends StatelessWidget {
  const ObjectLibraryDrawer({
    required this.notifier,
    required this.onClose,
    this.targetPosition,
    super.key,
  });

  final EditorNotifier notifier;
  final VoidCallback onClose;
  final Vector2? targetPosition;

  static const List<LibraryItem> items = [
    // Characters
    LibraryItem(name: 'Hero Fox', type: 'character', emoji: '🦊'),
    LibraryItem(name: 'Helper Bot', type: 'character', emoji: '🤖'),
    LibraryItem(name: 'Lucky Cat', type: 'character', emoji: '🐱'),
    // Platforms
    LibraryItem(name: 'Brick Floor', type: 'platform', emoji: '🧱'),
    LibraryItem(name: 'Wood Block', type: 'platform', emoji: '🪵'),
    LibraryItem(name: 'Stone Wall', type: 'platform', emoji: '🪨'),
    // Items
    LibraryItem(name: 'Shiny Gem', type: 'collectible', emoji: '💎'),
    LibraryItem(name: 'Gold Coin', type: 'collectible', emoji: '🟡'),
    LibraryItem(name: 'Magic Key', type: 'collectible', emoji: '🔑'),
    // Hazards
    LibraryItem(name: 'Wild Fire', type: 'obstacle', emoji: '🔥'),
    LibraryItem(name: 'Spooky Ghost', type: 'enemy', emoji: '👻'),
    LibraryItem(name: 'Cactus Spike', type: 'obstacle', emoji: '🌵'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        color: kColorSurface,
        border: const Border(top: BorderSide(color: kColorBorder)),
        boxShadow: kShadowMD,
      ),
      child: Column(
        children: [
          // Drawer header
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kSpaceLG,
              vertical: kSpaceSM,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Object Library'.toUpperCase(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: kColorTextSecondary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: onClose,
                ),
              ],
            ),
          ),
          const Divider(),
          // Items grid list
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(kSpaceMD),
              scrollDirection: Axis.horizontal,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: kSpaceMD,
                childAspectRatio: 1.1,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return GestureDetector(
                  onTap: () => _placeObject(item),
                  child: Container(
                    decoration: BoxDecoration(
                      color: kColorSurfaceElevated,
                      borderRadius: BorderRadius.circular(kRadiusMD),
                      border: Border.all(color: kColorBorder),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.emoji,
                          style: const TextStyle(fontSize: 40),
                        ),
                        const SizedBox(height: kSpaceXS),
                        Text(
                          item.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: kColorTextPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _placeObject(LibraryItem item) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final object = ObjectModel(
      id: 'obj_$timestamp',
      name: item.name,
      positionX: targetPosition?.x ?? 0.0,
      positionY: targetPosition?.y ?? 0.0,
      rotation: 0.0,
      scaleX: 1.0,
      scaleY: 1.0,
      visible: true,
      layer: 1,
      type: item.type,
      assetReference: item.emoji,
      skills: [],
      brain: const BrainModel(events: []),
      information: [],
    );

    notifier.addObject(object);
    // Auto-select the newly added object.
    notifier.selectionManager.selectObject(object.id);
  }
}
