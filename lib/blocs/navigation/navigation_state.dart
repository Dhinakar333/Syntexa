import 'package:equatable/equatable.dart';

class NavigationState extends Equatable {
  final String activeWidgetName;
  final int currentIndex;
  final int totalWidgets;
  final bool canGoPrevious;
  final bool canGoNext;
  final String? previousWidgetName;
  final String? nextWidgetName;

  const NavigationState({
    required this.activeWidgetName,
    this.currentIndex = 0,
    this.totalWidgets = 0,
    this.canGoPrevious = false,
    this.canGoNext = false,
    this.previousWidgetName,
    this.nextWidgetName,
  });

  const NavigationState.initial()
    : activeWidgetName = '',
      currentIndex = 0,
      totalWidgets = 0,
      canGoPrevious = false,
      canGoNext = false,
      previousWidgetName = null,
      nextWidgetName = null;

  NavigationState copyWith({
    String? activeWidgetName,
    int? currentIndex,
    int? totalWidgets,
    bool? canGoPrevious,
    bool? canGoNext,
    String? previousWidgetName,
    String? nextWidgetName,
  }) {
    return NavigationState(
      activeWidgetName: activeWidgetName ?? this.activeWidgetName,
      currentIndex: currentIndex ?? this.currentIndex,
      totalWidgets: totalWidgets ?? this.totalWidgets,
      canGoPrevious: canGoPrevious ?? this.canGoPrevious,
      canGoNext: canGoNext ?? this.canGoNext,
      previousWidgetName: previousWidgetName ?? this.previousWidgetName,
      nextWidgetName: nextWidgetName ?? this.nextWidgetName,
    );
  }

  @override
  List<Object?> get props => [
    activeWidgetName,
    currentIndex,
    totalWidgets,
    canGoPrevious,
    canGoNext,
    previousWidgetName,
    nextWidgetName,
  ];
}
