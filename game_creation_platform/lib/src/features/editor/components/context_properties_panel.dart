/// Game Creation Platform
/// ContextPropertiesPanel allows editing selected object properties or displays
/// general scene settings if no object is selected.
library;

import 'package:flutter/material.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../game/models/brain_model.dart';
import '../../../game/models/object_model.dart';
import '../state/editor_notifier.dart';

class ContextPropertiesPanel extends StatefulWidget {
  const ContextPropertiesPanel({
    required this.notifier,
    super.key,
  });

  final EditorNotifier notifier;

  @override
  State<ContextPropertiesPanel> createState() => _ContextPropertiesPanelState();
}

class _ContextPropertiesPanelState extends State<ContextPropertiesPanel> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    widget.notifier.selectionManager.addListener(_onSelectionChanged);
    _syncNameController();
  }

  @override
  void dispose() {
    widget.notifier.selectionManager.removeListener(_onSelectionChanged);
    _nameController.dispose();
    super.dispose();
  }

  void _onSelectionChanged() {
    setState(_syncNameController);
  }

  void _syncNameController() {
    final selectedId = widget.notifier.selectionManager.selectedObjectIds.firstOrNull;
    if (selectedId != null) {
      final obj = widget.notifier.activeScene?.objects
          .firstWhere((o) => o.id == selectedId, orElse: () => _emptyObject());
      if (obj != null && _nameController.text != obj.name) {
        _nameController.text = obj.name;
      }
    }
  }

  ObjectModel _emptyObject() {
    return const ObjectModel(
      id: '',
      name: '',
      positionX: 0,
      positionY: 0,
      rotation: 0,
      scaleX: 1,
      scaleY: 1,
      visible: true,
      layer: 1,
      type: '',
      assetReference: '',
      skills: [],
      brain: BrainModel(events: []),
      information: [],
    );
  }

  @override
  Widget build(BuildContext context) {
    final notifier = widget.notifier;
    final selectedId = notifier.selectionManager.selectedObjectIds.firstOrNull;

    if (selectedId == null) {
      return const _SceneSettingsPanel();
    }

    final obj = notifier.activeScene?.objects.firstWhere(
      (o) => o.id == selectedId,
      orElse: () => _emptyObject(),
    );

    if (obj == null || obj.id.isEmpty) {
      return const _SceneSettingsPanel();
    }

    return Container(
      width: 280,
      decoration: const BoxDecoration(
        color: kColorSurface,
        border: Border(left: BorderSide(color: kColorBorder)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(kSpaceMD),
            child: Row(
              children: [
                const Icon(Icons.settings_suggest_rounded, color: kColorCompanion),
                const SizedBox(width: kSpaceSM),
                Text(
                  'Properties'.toUpperCase(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: kColorTextPrimary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                ),
              ],
            ),
          ),
          const Divider(),
          // Properties list
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(kSpaceMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Object Name
                  Text('Name', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: kSpaceXS),
                  TextField(
                    controller: _nameController,
                    onChanged: (val) {
                      notifier.updateObjectTransform(obj.id, name: val);
                    },
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(kSpaceSM),
                    ),
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: kSpaceMD),

                  // Transform X
                  _NumericPropertyField(
                    label: 'Position X',
                    value: obj.positionX,
                    onChanged: (val) => notifier.updateObjectTransform(obj.id, x: val),
                  ),
                  const SizedBox(height: kSpaceMD),

                  // Transform Y
                  _NumericPropertyField(
                    label: 'Position Y',
                    value: obj.positionY,
                    onChanged: (val) => notifier.updateObjectTransform(obj.id, y: val),
                  ),
                  const SizedBox(height: kSpaceMD),

                  // Rotation slider
                  Text('Rotation (Degrees)', style: Theme.of(context).textTheme.bodySmall),
                  Slider(
                    value: (obj.rotation * 180 / 3.14159265).clamp(-180, 180),
                    min: -180,
                    max: 180,
                    divisions: 36,
                    label: '${(obj.rotation * 180 / 3.14159265).round()}°',
                    onChanged: (val) {
                      notifier.updateObjectTransform(
                        obj.id,
                        rotation: val * 3.14159265 / 180,
                        isTemporary: true,
                      );
                    },
                    onChangeEnd: (val) {
                      notifier.updateObjectTransform(
                        obj.id,
                        rotation: val * 3.14159265 / 180,
                        isTemporary: false,
                      );
                    },
                  ),
                  const SizedBox(height: kSpaceMD),

                  // Scale X
                  _NumericPropertyField(
                    label: 'Scale X',
                    value: obj.scaleX,
                    onChanged: (val) => notifier.updateObjectTransform(obj.id, scaleX: val),
                  ),
                  const SizedBox(height: kSpaceMD),

                  // Scale Y
                  _NumericPropertyField(
                    label: 'Scale Y',
                    value: obj.scaleY,
                    onChanged: (val) => notifier.updateObjectTransform(obj.id, scaleY: val),
                  ),
                  const SizedBox(height: kSpaceMD),

                  // Layer selector
                  Text('Layer', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: kSpaceXS),
                  DropdownButton<int>(
                    value: obj.layer.clamp(1, 5),
                    isExpanded: true,
                    items: [1, 2, 3, 4, 5].map((i) {
                      return DropdownMenuItem(
                        value: i,
                        child: Text('Layer $i', style: const TextStyle(fontSize: 14)),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        notifier.updateObjectTransform(obj.id, layer: val);
                      }
                    },
                  ),
                  const SizedBox(height: kSpaceLG),
                  const Divider(),
                  const SizedBox(height: kSpaceMD),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.copy_rounded, size: 16),
                          label: const Text('Duplicate'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: kSpaceSM),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(kRadiusMD),
                            ),
                          ),
                          onPressed: () {
                            notifier.duplicateSelected();
                          },
                        ),
                      ),
                      const SizedBox(width: kSpaceSM),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.delete_rounded, size: 16),
                          label: const Text('Delete'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kColorAccent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: kSpaceSM),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(kRadiusMD),
                            ),
                          ),
                          onPressed: () {
                            notifier.deleteSelected();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}

class _NumericPropertyField extends StatefulWidget {
  const _NumericPropertyField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<_NumericPropertyField> createState() => _NumericPropertyFieldState();
}

class _NumericPropertyFieldState extends State<_NumericPropertyField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value.toStringAsFixed(1));
    _focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant _NumericPropertyField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update the text field content only if changed externally and the field is not active.
    if (widget.value != oldWidget.value && !_focusNode.hasFocus) {
      _controller.text = widget.value.toStringAsFixed(1);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: kSpaceXS),
        TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (val) {
            final parsed = double.tryParse(val);
            if (parsed != null) {
              widget.onChanged(parsed);
            }
          },
          decoration: const InputDecoration(
            isDense: true,
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.all(kSpaceSM),
          ),
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}

class _SceneSettingsPanel extends StatelessWidget {
  const _SceneSettingsPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: const BoxDecoration(
        color: kColorSurface,
        border: Border(left: BorderSide(color: kColorBorder)),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.info_outline_rounded, size: 36, color: kColorTextMuted),
            const SizedBox(height: kSpaceSM),
            Text(
              'No Selection',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: kColorTextSecondary,
                  ),
            ),
            const SizedBox(height: kSpaceXS),
            Text(
              'Select an object on the canvas\nto edit its properties.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
