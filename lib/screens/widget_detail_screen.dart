import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/sandbox/sandbox_bloc.dart';
import '../blocs/sandbox/sandbox_event.dart';
import '../blocs/navigation/navigation_bloc.dart';
import '../blocs/navigation/navigation_event.dart';
import '../blocs/navigation/navigation_state.dart';
import '../core/responsive/responsive_layout.dart';
import '../widgets/practical_playground.dart';
import '../widgets/theory_card.dart';
import '../widgets/scaffold_with_drawer.dart';
import '../widgets/navigation_arrows_overlay.dart';
import '../data/widget_repository.dart';

class WidgetDetailScreen extends StatefulWidget {
  final String widgetName;

  const WidgetDetailScreen({
    super.key,
    required this.widgetName,
    this.sharedExamplePayload,
  });

  final String? sharedExamplePayload;

  @override
  State<WidgetDetailScreen> createState() => _WidgetDetailScreenState();
}

class _WidgetDetailScreenState extends State<WidgetDetailScreen> {
  bool isPracticalMode = false;
  late PageController _pageController;
  late final List<String> _allNames;

  @override
  void initState() {
    super.initState();
    _allNames = WidgetRepository().allWidgetNames;

    int initialIndex = _allNames.indexWhere(
      (name) =>
          name.toLowerCase().trim() == widget.widgetName.toLowerCase().trim(),
    );
    if (initialIndex == -1) initialIndex = 0;

    _pageController = PageController(initialPage: initialIndex);

    // Sync NavigationBloc and pre-load sandbox for instant practical mode
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final canonicalName = _allNames[initialIndex];
        context.read<NavigationBloc>().add(NavigateToIndex(initialIndex));
        context.read<SandboxBloc>().add(LoadWidgetSandbox(canonicalName));
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNavigationStateChanged(BuildContext context, NavigationState state) {
    if (_pageController.hasClients) {
      final currentPage =
          _pageController.page?.round() ?? _pageController.initialPage;
      if (currentPage != state.currentIndex) {
        _pageController.animateToPage(
          state.currentIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutCubic,
        );
      }
    }

    if (isPracticalMode) {
      context.read<SandboxBloc>().add(
        LoadWidgetSandbox(state.activeWidgetName),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWebOrDesktop = ResponsiveHelper.isWebOrDesktop(context);

    return BlocConsumer<NavigationBloc, NavigationState>(
      listenWhen: (prev, curr) =>
          prev.currentIndex != curr.currentIndex ||
          prev.activeWidgetName != curr.activeWidgetName,
      listener: _onNavigationStateChanged,
      builder: (context, navState) {
        final currentWidget = navState.activeWidgetName.isNotEmpty
            ? navState.activeWidgetName
            : widget.widgetName;

        return ScaffoldWithDrawer(
          isRoot: false,
          appBar: AppBar(
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    currentWidget,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                if (navState.totalWidgets > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${navState.currentIndex + 1}/${navState.totalWidgets}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              // Web quick arrow controls in app bar
              if (isWebOrDesktop) ...[
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  tooltip: 'Previous Widget (←)',
                  onPressed: navState.canGoPrevious
                      ? () => context.read<NavigationBloc>().add(
                          const NavigatePreviousWidget(),
                        )
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  tooltip: 'Next Widget (→)',
                  onPressed: navState.canGoNext
                      ? () => context.read<NavigationBloc>().add(
                          const NavigateNextWidget(),
                        )
                      : null,
                ),
                const SizedBox(width: 8),
              ],
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Theory'),
                      icon: Icon(Icons.book_outlined),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Practical'),
                      icon: Icon(Icons.code),
                    ),
                  ],
                  selected: {isPracticalMode},
                  onSelectionChanged: (newSelection) {
                    setState(() => isPracticalMode = newSelection.first);
                    if (isPracticalMode) {
                      context.read<SandboxBloc>().add(
                        LoadWidgetSandbox(currentWidget),
                      );
                    }
                  },
                  showSelectedIcon: false,
                ),
              ),
            ],
          ),
          body: NavigationArrowsOverlay(
            child: isPracticalMode
                ? PracticalPlayground(
                    widgetName: currentWidget,
                    sharedExamplePayload: widget.sharedExamplePayload,
                  )
                : _buildTheoreticalMode(context),
          ),
        );
      },
    );
  }

  Widget _buildTheoreticalMode(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Column(
      children: [
        if (isMobile)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            color: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.swipe_outlined,
                  size: 14,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(width: 6),
                Text(
                  'Swipe left or right to change widget',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: _allNames.length,
            onPageChanged: (index) {
              context.read<NavigationBloc>().add(NavigateToIndex(index));
            },
            itemBuilder: (context, index) {
              return TheoryCard(widgetName: _allNames[index]);
            },
          ),
        ),
      ],
    );
  }
}
