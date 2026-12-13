import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> layoutConfigs = {
  'Container': WidgetSandboxConfig(
    widgetName: 'Container',
    properties: const [
      PropertyDefinition(
        name: 'width',
        type: PropertyType.slider,
        defaultValue: 100.0,
        min: 50.0,
        max: 300.0,
      ),
      PropertyDefinition(
        name: 'height',
        type: PropertyType.slider,
        defaultValue: 100.0,
        min: 50.0,
        max: 300.0,
      ),
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'padding',
        type: PropertyType.slider,
        defaultValue: 0.0,
        min: 0.0,
        max: 50.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        width: props['width'],
        height: props['height'],
        color: props['color'],
        padding: EdgeInsets.all(props['padding']),
        child: const Text('Child', style: TextStyle(color: Colors.white)),
      );
    },
    codeBuilder: (props) {
      return '''Container(
  width: ${props['width']},
  height: ${props['height']},
  color: _color, // ${props['color']}
  padding: EdgeInsets.all(${props['padding']}),
  child: const Text('Child', style: TextStyle(color: Colors.white)),
)''';
    },
  ),
  'Row': WidgetSandboxConfig(
    widgetName: 'Row',
    properties: const [
      PropertyDefinition(
        name: 'mainAxisAlignment',
        type: PropertyType.dropdown,
        defaultValue: 'start',
        options: [
          'start',
          'center',
          'end',
          'spaceBetween',
          'spaceAround',
          'spaceEvenly',
        ],
      ),
      PropertyDefinition(
        name: 'crossAxisAlignment',
        type: PropertyType.dropdown,
        defaultValue: 'center',
        options: ['start', 'center', 'end', 'stretch'],
      ),
    ],
    previewBuilder: (props) {
      MainAxisAlignment ma = MainAxisAlignment.start;
      switch (props['mainAxisAlignment']) {
        case 'center':
          ma = MainAxisAlignment.center;
          break;
        case 'end':
          ma = MainAxisAlignment.end;
          break;
        case 'spaceBetween':
          ma = MainAxisAlignment.spaceBetween;
          break;
        case 'spaceAround':
          ma = MainAxisAlignment.spaceAround;
          break;
        case 'spaceEvenly':
          ma = MainAxisAlignment.spaceEvenly;
          break;
      }
      CrossAxisAlignment ca = CrossAxisAlignment.center;
      switch (props['crossAxisAlignment']) {
        case 'start':
          ca = CrossAxisAlignment.start;
          break;
        case 'end':
          ca = CrossAxisAlignment.end;
          break;
        case 'stretch':
          ca = CrossAxisAlignment.stretch;
          break;
      }
      return Container(
        color: Colors.grey.shade800,
        height: 150,
        child: Row(
          mainAxisAlignment: ma,
          crossAxisAlignment: ca,
          children: [
            Container(width: 50, height: 50, color: Colors.red),
            Container(width: 50, height: 50, color: Colors.green),
            Container(width: 50, height: 50, color: Colors.blue),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''Row(
  mainAxisAlignment: MainAxisAlignment.${props['mainAxisAlignment']},
  crossAxisAlignment: CrossAxisAlignment.${props['crossAxisAlignment']},
  children: [
    Container(width: 50, height: 50, color: Colors.red),
    Container(width: 50, height: 50, color: Colors.green),
    Container(width: 50, height: 50, color: Colors.blue),
  ],
)''';
    },
  ),
  'Column': WidgetSandboxConfig(
    widgetName: 'Column',
    properties: const [
      PropertyDefinition(
        name: 'mainAxisAlignment',
        type: PropertyType.dropdown,
        defaultValue: 'start',
        options: [
          'start',
          'center',
          'end',
          'spaceBetween',
          'spaceAround',
          'spaceEvenly',
        ],
      ),
      PropertyDefinition(
        name: 'crossAxisAlignment',
        type: PropertyType.dropdown,
        defaultValue: 'center',
        options: ['start', 'center', 'end', 'stretch'],
      ),
    ],
    previewBuilder: (props) {
      MainAxisAlignment ma = MainAxisAlignment.start;
      switch (props['mainAxisAlignment']) {
        case 'center':
          ma = MainAxisAlignment.center;
          break;
        case 'end':
          ma = MainAxisAlignment.end;
          break;
        case 'spaceBetween':
          ma = MainAxisAlignment.spaceBetween;
          break;
        case 'spaceAround':
          ma = MainAxisAlignment.spaceAround;
          break;
        case 'spaceEvenly':
          ma = MainAxisAlignment.spaceEvenly;
          break;
      }
      CrossAxisAlignment ca = CrossAxisAlignment.center;
      switch (props['crossAxisAlignment']) {
        case 'start':
          ca = CrossAxisAlignment.start;
          break;
        case 'end':
          ca = CrossAxisAlignment.end;
          break;
        case 'stretch':
          ca = CrossAxisAlignment.stretch;
          break;
      }
      return Container(
        color: Colors.grey.shade800,
        width: 150,
        child: Column(
          mainAxisAlignment: ma,
          crossAxisAlignment: ca,
          children: [
            Container(width: 50, height: 50, color: Colors.red),
            Container(width: 50, height: 50, color: Colors.green),
            Container(width: 50, height: 50, color: Colors.blue),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''Column(
  mainAxisAlignment: MainAxisAlignment.${props['mainAxisAlignment']},
  crossAxisAlignment: CrossAxisAlignment.${props['crossAxisAlignment']},
  children: [
    Container(width: 50, height: 50, color: Colors.red),
    Container(width: 50, height: 50, color: Colors.green),
    Container(width: 50, height: 50, color: Colors.blue),
  ],
)''';
    },
  ),
  'Padding': WidgetSandboxConfig(
    widgetName: 'Padding',
    properties: const [
      PropertyDefinition(
        name: 'all',
        type: PropertyType.slider,
        defaultValue: 16.0,
        min: 0.0,
        max: 100.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade800,
        child: Padding(
          padding: EdgeInsets.all(props['all']),
          child: Container(
            color: Colors.blue,
            width: 100,
            height: 100,
            child: const Center(child: Text('Child')),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Padding(
  padding: EdgeInsets.all(${props['all']}),
  child: Container(
    color: Colors.blue,
    width: 100,
    height: 100,
    child: Center(child: Text('Child')),
  ),
)''';
    },
  ),
  'Center': WidgetSandboxConfig(
    widgetName: 'Center',
    properties: const [
      PropertyDefinition(
        name: 'childColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.red,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        width: 200,
        height: 200,
        color: Colors.grey.shade800,
        child: Center(
          child: Container(width: 50, height: 50, color: props['childColor']),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Center(
  child: Container(
    width: 50,
    height: 50,
    color: _color, // ${props['childColor']}
  ),
)''';
    },
  ),
  'Expanded': WidgetSandboxConfig(
    widgetName: 'Expanded',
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
        height: 100,
        color: Colors.grey.shade800,
        child: Row(
          children: [
            Container(width: 50, color: Colors.blue),
            Expanded(
              flex: (props['flex'] as double).toInt(),
              child: Container(color: Colors.green),
            ),
            Container(width: 50, color: Colors.red),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''Row(
  children: [
    Container(width: 50, color: Colors.blue),
    Expanded(
      flex: ${(props['flex'] as double).toInt()},
      child: Container(color: Colors.green),
    ),
    Container(width: 50, color: Colors.red),
  ],
)''';
    },
  ),
  'SizedBox': WidgetSandboxConfig(
    widgetName: 'SizedBox',
    properties: const [
      PropertyDefinition(
        name: 'width',
        type: PropertyType.slider,
        defaultValue: 100.0,
        min: 20.0,
        max: 200.0,
      ),
      PropertyDefinition(
        name: 'height',
        type: PropertyType.slider,
        defaultValue: 50.0,
        min: 20.0,
        max: 200.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade800,
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: props['width'],
          height: props['height'],
          child: Container(color: Colors.blue),
        ),
      );
    },
    codeBuilder: (props) {
      return '''SizedBox(
  width: ${props['width']},
  height: ${props['height']},
  child: Container(color: Colors.blue),
)''';
    },
  ),
  'Align': WidgetSandboxConfig(
    widgetName: 'Align',
    properties: const [
      PropertyDefinition(
        name: 'alignment',
        type: PropertyType.dropdown,
        defaultValue: 'center',
        options: [
          'topLeft',
          'topCenter',
          'topRight',
          'centerLeft',
          'center',
          'centerRight',
          'bottomLeft',
          'bottomCenter',
          'bottomRight',
        ],
      ),
    ],
    previewBuilder: (props) {
      Alignment align = Alignment.center;
      switch (props['alignment']) {
        case 'topLeft':
          align = Alignment.topLeft;
          break;
        case 'topCenter':
          align = Alignment.topCenter;
          break;
        case 'topRight':
          align = Alignment.topRight;
          break;
        case 'centerLeft':
          align = Alignment.centerLeft;
          break;
        case 'center':
          align = Alignment.center;
          break;
        case 'centerRight':
          align = Alignment.centerRight;
          break;
        case 'bottomLeft':
          align = Alignment.bottomLeft;
          break;
        case 'bottomCenter':
          align = Alignment.bottomCenter;
          break;
        case 'bottomRight':
          align = Alignment.bottomRight;
          break;
      }
      return Container(
        width: 200,
        height: 200,
        color: Colors.grey.shade800,
        child: Align(
          alignment: align,
          child: Container(width: 50, height: 50, color: Colors.red),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Align(
  alignment: Alignment.${props['alignment']},
  child: Container(width: 50, height: 50, color: Colors.red),
)''';
    },
  ),
};
