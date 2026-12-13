import 'package:flutter/widgets.dart';
import 'property_definition.dart';

class WidgetSandboxConfig {
  final String widgetName;
  final List<PropertyDefinition> properties;
  final Widget Function(Map<String, dynamic> props) previewBuilder;
  final String Function(Map<String, dynamic> props) codeBuilder;

  const WidgetSandboxConfig({
    required this.widgetName,
    required this.properties,
    required this.previewBuilder,
    required this.codeBuilder,
  });
}
