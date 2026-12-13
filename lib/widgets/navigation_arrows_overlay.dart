import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/navigation/navigation_bloc.dart';
import '../blocs/navigation/navigation_event.dart';
import '../blocs/navigation/navigation_state.dart';
import '../core/responsive/responsive_layout.dart';

/// Wraps widget detail views with Web/Desktop floating navigation arrows
/// and keyboard arrow-key navigation support (← and →).
class NavigationArrowsOverlay extends StatefulWidget {
  final Widget child;

  const NavigationArrowsOverlay({super.key, required this.child});

  @override
  State<NavigationArrowsOverlay> createState() =>
      _NavigationArrowsOverlayState();
}

class _NavigationArrowsOverlayState extends State<NavigationArrowsOverlay> {
  final FocusNode _keyboardFocusNode = FocusNode();

  @override
  void dispose() {
    _keyboardFocusNode.dispose();
    super.dispose();
  }

  void _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return;

    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      final navBloc = context.read<NavigationBloc>();
      if (navBloc.state.canGoPrevious) {
        navBloc.add(const NavigatePreviousWidget());
      }
    } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
      final navBloc = context.read<NavigationBloc>();
      if (navBloc.state.canGoNext) {
        navBloc.add(const NavigateNextWidget());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSideArrows = ResponsiveHelper.width(context) > 768;

    return KeyboardListener(
      focusNode: _keyboardFocusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return Stack(
            children: [
              widget.child,
              // Previous Widget Arrow (Web Left on wide screens)
              if (showSideArrows && state.canGoPrevious)
                Positioned(
                  left: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _WebNavigationArrowButton(
                      direction: _ArrowDirection.left,
                      widgetName: state.previousWidgetName ?? 'Previous',
                      onPressed: () {
                        context.read<NavigationBloc>().add(
                          const NavigatePreviousWidget(),
                        );
                      },
                    ),
                  ),
                ),
              // Next Widget Arrow (Web Right on wide screens)
              if (showSideArrows && state.canGoNext)
                Positioned(
                  right: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _WebNavigationArrowButton(
                      direction: _ArrowDirection.right,
                      widgetName: state.nextWidgetName ?? 'Next',
                      onPressed: () {
                        context.read<NavigationBloc>().add(
                          const NavigateNextWidget(),
                        );
                      },
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

enum _ArrowDirection { left, right }

class _WebNavigationArrowButton extends StatefulWidget {
  final _ArrowDirection direction;
  final String widgetName;
  final VoidCallback onPressed;

  const _WebNavigationArrowButton({
    required this.direction,
    required this.widgetName,
    required this.onPressed,
  });

  @override
  State<_WebNavigationArrowButton> createState() =>
      _WebNavigationArrowButtonState();
}

class _WebNavigationArrowButtonState extends State<_WebNavigationArrowButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLeft = widget.direction == _ArrowDirection.left;
    final shortcutHint = isLeft ? '←' : '→';

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Tooltip(
        message:
            '${isLeft ? "Previous" : "Next"}: ${widget.widgetName} ($shortcutHint)',
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: _isHovered ? 14 : 10,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: _isHovered
                  ? theme.colorScheme.primaryContainer
                  : theme.colorScheme.surface.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: _isHovered
                    ? theme.colorScheme.primary
                    : theme.dividerColor.withValues(alpha: 0.3),
                width: _isHovered ? 1.5 : 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: _isHovered ? 0.2 : 0.08,
                  ),
                  blurRadius: _isHovered ? 14 : 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isLeft)
                  Icon(
                    Icons.chevron_left_rounded,
                    size: 26,
                    color: _isHovered
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface,
                  ),
                if (_isHovered) ...[
                  const SizedBox(width: 4),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 120),
                    child: Text(
                      widget.widgetName,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                ],
                if (!isLeft)
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 26,
                    color: _isHovered
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
