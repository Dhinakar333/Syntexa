import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

import '../property_definition.dart';
import '../widget_sandbox_config.dart';

/// An immutable, declarative lesson. Metadata is intentionally independent of
/// the screen so it can be extended without changing existing navigation.
class WidgetLesson extends Equatable {
  final String id;
  final String title;
  final String summary;
  final List<String> learningObjectives;
  final List<PropertyDefinition> properties;
  final List<CodeExample> examples;
  final List<Exercise> exercises;
  final List<AccessibilityRule> accessibilityRules;
  final WidgetSandboxConfig? sandbox;

  const WidgetLesson({
    required this.id,
    required this.title,
    required this.summary,
    this.learningObjectives = const [],
    this.properties = const [],
    this.examples = const [],
    this.exercises = const [],
    this.accessibilityRules = const [],
    this.sandbox,
  });

  /// Converts the existing sandbox format without requiring configs to change.
  factory WidgetLesson.fromSandbox(WidgetSandboxConfig config) {
    return WidgetLesson(
      id: config.widgetName,
      title: config.widgetName,
      summary: 'Explore ${config.widgetName} with live, configurable examples.',
      properties: config.properties,
      sandbox: config,
      examples: [
        CodeExample(
          id: '${config.widgetName}-interactive',
          title: 'Interactive example',
          description: 'Edit the properties to update this Dart example.',
          code: config.codeBuilder({
            for (final p in config.properties) p.name: p.defaultValue,
          }),
        ),
      ],
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    summary,
    learningObjectives,
    properties,
    examples,
    exercises,
  ];
}

@immutable
class CodeExample extends Equatable {
  final String id;
  final String title;
  final String description;
  final String code;

  const CodeExample({
    required this.id,
    required this.title,
    required this.code,
    this.description = '',
  });

  @override
  List<Object?> get props => [id, title, description, code];
}

@immutable
class Exercise extends Equatable {
  final String id;
  final String title;
  final String prompt;
  final String hint;
  final String solution;
  final Map<String, dynamic> initialProperties;
  final Map<String, dynamic> expectedProperties;

  const Exercise({
    required this.id,
    required this.title,
    required this.prompt,
    required this.hint,
    required this.solution,
    this.initialProperties = const {},
    this.expectedProperties = const {},
  });

  @override
  List<Object?> get props => [
    id,
    title,
    prompt,
    hint,
    solution,
    initialProperties,
    expectedProperties,
  ];
}

enum AccessibilityRuleType {
  minimumTouchTarget,
  colorContrast,
  textScale,
  semantics,
}

@immutable
class AccessibilityRule extends Equatable {
  final String id;
  final String title;
  final String description;
  final AccessibilityRuleType type;
  final String foregroundProperty;
  final String backgroundProperty;
  final double minimumContrast;
  final double minimumSize;

  const AccessibilityRule({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.foregroundProperty = 'foregroundColor',
    this.backgroundProperty = 'backgroundColor',
    this.minimumContrast = 4.5,
    this.minimumSize = 48,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    type,
    foregroundProperty,
    backgroundProperty,
    minimumContrast,
    minimumSize,
  ];
}
