import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> utilityConfigs = {
  'Visibility': WidgetSandboxConfig(
    widgetName: 'Visibility',
    properties: const [
      PropertyDefinition(
        name: 'visible',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade900,
        width: 200,
        height: 200,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Always Visible', style: TextStyle(color: Colors.white)),
            const SizedBox(height: 10),
            Visibility(
              visible: props['visible'],
              child: Container(
                width: 100,
                height: 50,
                color: Colors.blue,
                alignment: Alignment.center,
                child: const Text(
                  'Toggle Me',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text('Always Visible', style: TextStyle(color: Colors.white)),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''Visibility(
  visible: ${props['visible']},
  child: Container(
    color: Colors.blue,
    child: Text('Toggle Me'),
  ),
)''';
    },
  ),
  'Spacer': WidgetSandboxConfig(
    widgetName: 'Spacer',
    properties: const [
      PropertyDefinition(
        name: 'flex',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 1.0,
        max: 5.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade900,
        height: 100,
        child: Row(
          children: [
            Container(width: 50, color: Colors.red),
            Spacer(flex: (props['flex'] as double).toInt()),
            Container(width: 50, color: Colors.green),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''Row(
  children: [
    Container(width: 50, color: Colors.red),
    Spacer(flex: ${(props['flex'] as double).toInt()}),
    Container(width: 50, color: Colors.green),
  ],
)''';
    },
  ),
  'Flexible': WidgetSandboxConfig(
    widgetName: 'Flexible',
    properties: const [
      PropertyDefinition(
        name: 'flex',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 1.0,
        max: 5.0,
      ),
      PropertyDefinition(
        name: 'fit',
        type: PropertyType.dropdown,
        defaultValue: 'loose',
        options: ['loose', 'tight'],
      ),
    ],
    previewBuilder: (props) {
      FlexFit fit = props['fit'] == 'tight' ? FlexFit.tight : FlexFit.loose;
      return Container(
        color: Colors.grey.shade900,
        height: 100,
        child: Row(
          children: [
            Container(width: 50, color: Colors.red),
            Flexible(
              flex: (props['flex'] as double).toInt(),
              fit: fit,
              child: Container(
                width: 200,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    'Flexible',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            Container(width: 50, color: Colors.green),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''Row(
  children: [
    Container(width: 50, color: Colors.red),
    Flexible(
      flex: ${(props['flex'] as double).toInt()},
      fit: FlexFit.${props['fit']},
      child: Container(color: Colors.blue),
    ),
    Container(width: 50, color: Colors.green),
  ],
)''';
    },
  ),
};
