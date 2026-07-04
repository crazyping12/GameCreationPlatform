/// Game Creation Platform
/// PlatformScaffold — the base scaffold used by every screen in the app.
///
/// Renders the page content inside a [Stack] so the Companion overlay
/// always floats above without each screen having to manage it individually.
/// Screens register their [CompanionContext] automatically on mount.
library;

import 'package:flutter/material.dart';
import '../../companion/companion_notifier.dart';
import '../../companion/companion_pointer_overlay.dart';
import '../../companion/companion_provider.dart';
import '../../companion/companion_widget.dart';

/// The base scaffold for every platform screen.
///
/// Usage:
/// ```dart
/// PlatformScaffold(
///   companionContext: CompanionContext.home,
///   child: MyContent(),
/// )
/// ```
class PlatformScaffold extends StatefulWidget {
  const PlatformScaffold({
    required this.child,
    required this.companionContext,
    this.appBar,
    this.backgroundColor,
    super.key,
  });

  /// The main page content.
  final Widget child;

  /// The context this screen represents — used by the Companion to provide
  /// relevant guidance.
  final CompanionContext companionContext;

  /// Optional app bar. Most screens will not use one.
  final PreferredSizeWidget? appBar;

  final Color? backgroundColor;

  @override
  State<PlatformScaffold> createState() => _PlatformScaffoldState();
}

class _PlatformScaffoldState extends State<PlatformScaffold> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Only register the context if this screen/route is currently the topmost active route.
    // This prevents background screens in the navigator stack from competing over
    // registering their context and causing infinite update loops.
    final isCurrent = ModalRoute.of(context)?.isCurrent ?? false;
    if (isCurrent) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          CompanionProvider.read(context).registerContext(widget.companionContext);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final companion = CompanionProvider.of(context);

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: widget.appBar,
      body: Stack(
        children: [
          // Main screen content fills the available space.
          widget.child,

          // Pulsing pointer overlay — highlights companion-targeted widgets.
          CompanionPointerOverlay(notifier: companion),

          // Companion overlay — always on top, never blocking primary content.
          CompanionWidget(notifier: companion),
        ],
      ),
    );
  }
}
