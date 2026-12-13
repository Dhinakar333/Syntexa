import 'package:flutter_bloc/flutter_bloc.dart';
import 'sandbox_event.dart';
import 'sandbox_state.dart';
import '../../data/sandbox_registry.dart';

class SandboxBloc extends Bloc<SandboxEvent, SandboxState> {
  SandboxBloc() : super(SandboxState.initial()) {
    on<LoadWidgetSandbox>(_onLoadWidgetSandbox);
    on<PropertyChanged>(_onPropertyChanged);
    on<ResetSandbox>(_onResetSandbox);
    on<ImportSandboxProperties>(_onImportSandboxProperties);
  }

  void _onLoadWidgetSandbox(
    LoadWidgetSandbox event,
    Emitter<SandboxState> emit,
  ) {
    final config = sandboxRegistry[event.widgetName];
    if (config == null) return;

    final initialProps = <String, dynamic>{};
    for (var prop in config.properties) {
      initialProps[prop.name] = prop.defaultValue;
    }

    final code = config.codeBuilder(initialProps);

    emit(
      SandboxState(
        widgetName: event.widgetName,
        currentProperties: initialProps,
        generatedCode: code,
      ),
    );
  }

  void _onPropertyChanged(PropertyChanged event, Emitter<SandboxState> emit) {
    if (state.widgetName.isEmpty) return;

    final config = sandboxRegistry[state.widgetName];
    if (config == null) return;

    final newProps = Map<String, dynamic>.from(state.currentProperties);
    newProps[event.propertyName] = event.newValue;

    final newCode = config.codeBuilder(newProps);

    emit(state.copyWith(currentProperties: newProps, generatedCode: newCode));
  }

  void _onResetSandbox(ResetSandbox event, Emitter<SandboxState> emit) {
    if (state.widgetName.isEmpty) return;

    add(LoadWidgetSandbox(state.widgetName));
  }
}

void _onImportSandboxProperties(
  ImportSandboxProperties event,
  Emitter<SandboxState> emit,
) {
  final config = sandboxRegistry[event.widgetName];
  if (config == null) return;
  final properties = <String, dynamic>{
    for (final property in config.properties)
      property.name: event.properties[property.name] ?? property.defaultValue,
  };
  emit(
    SandboxState(
      widgetName: event.widgetName,
      currentProperties: properties,
      generatedCode: config.codeBuilder(properties),
    ),
  );
}
