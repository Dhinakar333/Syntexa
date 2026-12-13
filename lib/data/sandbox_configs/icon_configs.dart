import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> iconConfigs = {
  'Icon': WidgetSandboxConfig(
    widgetName: 'Icon',
    properties: const [
      PropertyDefinition(
        name: 'size',
        type: PropertyType.slider,
        defaultValue: 48.0,
        min: 12.0,
        max: 200.0,
      ),
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
    ],
    previewBuilder: (props) {
      return Icon(Icons.star, size: props['size'], color: props['color']);
    },
    codeBuilder: (props) {
      return '''Icon(
  Icons.star,
  size: ${props['size']},
  color: _color, // ${props['color']}
)''';
    },
  ),
};
