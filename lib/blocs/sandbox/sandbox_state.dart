import 'package:equatable/equatable.dart';

class SandboxState extends Equatable {
  final String widgetName;
  final Map<String, dynamic> currentProperties;
  final String generatedCode;

  const SandboxState({
    required this.widgetName,
    required this.currentProperties,
    required this.generatedCode,
  });

  factory SandboxState.initial() {
    return const SandboxState(
      widgetName: '',
      currentProperties: {},
      generatedCode: '',
    );
  }

  SandboxState copyWith({
    String? widgetName,
    Map<String, dynamic>? currentProperties,
    String? generatedCode,
  }) {
    return SandboxState(
      widgetName: widgetName ?? this.widgetName,
      currentProperties: currentProperties ?? this.currentProperties,
      generatedCode: generatedCode ?? this.generatedCode,
    );
  }

  @override
  List<Object?> get props => [widgetName, currentProperties, generatedCode];
}
