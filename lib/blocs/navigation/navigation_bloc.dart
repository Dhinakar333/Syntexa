import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/widget_repository.dart';
import 'navigation_event.dart';
import 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  final WidgetRepository _repository;

  NavigationBloc({WidgetRepository? repository})
    : _repository = repository ?? WidgetRepository(),
      super(const NavigationState.initial()) {
    on<UpdateActiveWidget>(_onUpdateActiveWidget);
    on<NavigateNextWidget>(_onNavigateNextWidget);
    on<NavigatePreviousWidget>(_onNavigatePreviousWidget);
    on<NavigateToIndex>(_onNavigateToIndex);
  }

  void _onUpdateActiveWidget(
    UpdateActiveWidget event,
    Emitter<NavigationState> emit,
  ) {
    final allNames = _repository.allWidgetNames;
    if (allNames.isEmpty) {
      emit(NavigationState(activeWidgetName: event.widgetName));
      return;
    }

    final trimmed = event.widgetName.toLowerCase().trim();
    final idx = allNames.indexWhere((n) => n.toLowerCase().trim() == trimmed);

    if (idx == -1) {
      emit(
        NavigationState(
          activeWidgetName: event.widgetName,
          currentIndex: 0,
          totalWidgets: allNames.length,
          canGoPrevious: false,
          canGoNext: allNames.length > 1,
          nextWidgetName: allNames.length > 1 ? allNames[1] : null,
        ),
      );
      return;
    }

    _emitIndex(emit, allNames, idx);
  }

  void _onNavigateNextWidget(
    NavigateNextWidget event,
    Emitter<NavigationState> emit,
  ) {
    final allNames = _repository.allWidgetNames;
    if (allNames.isEmpty) return;

    if (state.currentIndex < allNames.length - 1) {
      _emitIndex(emit, allNames, state.currentIndex + 1);
    }
  }

  void _onNavigatePreviousWidget(
    NavigatePreviousWidget event,
    Emitter<NavigationState> emit,
  ) {
    final allNames = _repository.allWidgetNames;
    if (allNames.isEmpty) return;

    if (state.currentIndex > 0) {
      _emitIndex(emit, allNames, state.currentIndex - 1);
    }
  }

  void _onNavigateToIndex(
    NavigateToIndex event,
    Emitter<NavigationState> emit,
  ) {
    final allNames = _repository.allWidgetNames;
    if (allNames.isEmpty) return;

    if (event.index >= 0 && event.index < allNames.length) {
      _emitIndex(emit, allNames, event.index);
    }
  }

  void _emitIndex(
    Emitter<NavigationState> emit,
    List<String> allNames,
    int index,
  ) {
    final current = allNames[index];
    final canPrev = index > 0;
    final canNext = index < allNames.length - 1;

    emit(
      NavigationState(
        activeWidgetName: current,
        currentIndex: index,
        totalWidgets: allNames.length,
        canGoPrevious: canPrev,
        canGoNext: canNext,
        previousWidgetName: canPrev ? allNames[index - 1] : null,
        nextWidgetName: canNext ? allNames[index + 1] : null,
      ),
    );
  }
}
