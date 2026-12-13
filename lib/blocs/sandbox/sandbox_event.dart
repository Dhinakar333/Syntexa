import 'package:equatable/equatable.dart';

abstract class SandboxEvent extends Equatable {
  const SandboxEvent();

  @override
  List<Object?> get props => [];
}

class LoadWidgetSandbox extends SandboxEvent {
  final String widgetName;

  const LoadWidgetSandbox(this.widgetName);

  @override
  List<Object?> get props => [widgetName];
}

class PropertyChanged extends SandboxEvent {
  final String propertyName;
  final dynamic newValue;

  const PropertyChanged(this.propertyName, this.newValue);

  @override
  List<Object?> get props => [propertyName, newValue];
}

class ResetSandbox extends SandboxEvent {}

/// Applies a validated shared example through the same code-generation path as
/// the existing property controls.
class ImportSandboxProperties extends SandboxEvent {
  final String widgetName;
  final Map<String, dynamic> properties;

  const ImportSandboxProperties(this.widgetName, this.properties);

  @override
  List<Object?> get props => [widgetName, properties];
}
