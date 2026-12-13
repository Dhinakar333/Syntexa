import 'package:equatable/equatable.dart';

abstract class NavigationEvent extends Equatable {
  const NavigationEvent();

  @override
  List<Object?> get props => [];
}

/// Updates active widget by its canonical or typed name.
class UpdateActiveWidget extends NavigationEvent {
  final String widgetName;

  const UpdateActiveWidget(this.widgetName);

  @override
  List<Object?> get props => [widgetName];
}

/// Navigates to the next widget in sequence (Web arrow button or Right Arrow key).
class NavigateNextWidget extends NavigationEvent {
  const NavigateNextWidget();
}

/// Navigates to the previous widget in sequence (Web arrow button or Left Arrow key).
class NavigatePreviousWidget extends NavigationEvent {
  const NavigatePreviousWidget();
}

/// Navigates directly to an index (e.g. mobile swipe in PageView).
class NavigateToIndex extends NavigationEvent {
  final int index;

  const NavigateToIndex(this.index);

  @override
  List<Object?> get props => [index];
}
