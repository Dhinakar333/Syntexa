import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> interactionConfigs = {
  'GestureDetector': WidgetSandboxConfig(
    widgetName: 'GestureDetector',
    properties: const [
      PropertyDefinition(
        name: 'behavior',
        type: PropertyType.dropdown,
        defaultValue: 'opaque',
        options: ['deferToChild', 'opaque', 'translucent'],
      ),
    ],
    previewBuilder: (props) {
      HitTestBehavior behavior = HitTestBehavior.opaque;
      switch (props['behavior']) {
        case 'deferToChild':
          behavior = HitTestBehavior.deferToChild;
          break;
        case 'translucent':
          behavior = HitTestBehavior.translucent;
          break;
      }
      return GestureDetector(
        behavior: behavior,
        onTap: () {}, // Handled invisibly for preview
        child: Container(
          width: 150,
          height: 150,
          color: Colors.blue.withValues(alpha: 0.5),
          child: const Center(child: Text('Tap Me!')),
        ),
      );
    },
    codeBuilder: (props) {
      return '''GestureDetector(
  behavior: HitTestBehavior.${props['behavior']},
  onTap: () {
    print('Tapped!');
  },
  child: Container(
    width: 150,
    height: 150,
    color: Colors.blue.withOpacity(0.5),
    child: Center(child: Text('Tap Me!')),
  ),
)''';
    },
  ),
  'InkWell': WidgetSandboxConfig(
    widgetName: 'InkWell',
    properties: const [
      PropertyDefinition(
        name: 'splashColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.red,
      ),
      PropertyDefinition(
        name: 'highlightColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.yellow,
      ),
    ],
    previewBuilder: (props) {
      return Material(
        color: Colors.blue,
        child: InkWell(
          splashColor: props['splashColor'],
          highlightColor: props['highlightColor'],
          onTap: () {}, // Required to show ripple
          child: const SizedBox(
            width: 150,
            height: 150,
            child: Center(
              child: Text(
                'Tap for Ripple',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Material(
  color: Colors.blue,
  child: InkWell(
    splashColor: _splashColor, // ${props['splashColor']}
    highlightColor: _highlightColor, // ${props['highlightColor']}
    onTap: () {
      print('Tapped!');
    },
    child: SizedBox(
      width: 150,
      height: 150,
      child: Center(child: Text('Tap for Ripple')),
    ),
  ),
)''';
    },
  ),
};
