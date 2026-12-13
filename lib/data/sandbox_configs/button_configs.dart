import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> buttonConfigs = {
  'ElevatedButton': WidgetSandboxConfig(
    widgetName: 'ElevatedButton',
    properties: const [
      PropertyDefinition(
        name: 'text',
        type: PropertyType.textInput,
        defaultValue: 'Click Me',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'foregroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'elevation',
        type: PropertyType.slider,
        defaultValue: 2.0,
        min: 0.0,
        max: 20.0,
      ),
    ],
    previewBuilder: (props) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: props['backgroundColor'],
          foregroundColor: props['foregroundColor'],
          elevation: props['elevation'],
        ),
        onPressed: () {},
        child: Text(props['text']),
      );
    },
    codeBuilder: (props) {
      return '''ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: _bgColor, // ${props['backgroundColor']}
    foregroundColor: _fgColor, // ${props['foregroundColor']}
    elevation: ${props['elevation']},
  ),
  onPressed: () {},
  child: Text('${props['text']}'),
)''';
    },
  ),
  'TextButton': WidgetSandboxConfig(
    widgetName: 'TextButton',
    properties: const [
      PropertyDefinition(
        name: 'text',
        type: PropertyType.textInput,
        defaultValue: 'Text Button',
      ),
      PropertyDefinition(
        name: 'foregroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
    ],
    previewBuilder: (props) {
      return TextButton(
        style: TextButton.styleFrom(foregroundColor: props['foregroundColor']),
        onPressed: () {},
        child: Text(props['text']),
      );
    },
    codeBuilder: (props) {
      return '''TextButton(
  style: TextButton.styleFrom(
    foregroundColor: _fgColor, // ${props['foregroundColor']}
  ),
  onPressed: () {},
  child: Text('${props['text']}'),
)''';
    },
  ),
  'OutlinedButton': WidgetSandboxConfig(
    widgetName: 'OutlinedButton',
    properties: const [
      PropertyDefinition(
        name: 'text',
        type: PropertyType.textInput,
        defaultValue: 'Outlined',
      ),
      PropertyDefinition(
        name: 'foregroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'borderWidth',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 1.0,
        max: 10.0,
      ),
    ],
    previewBuilder: (props) {
      return OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: props['foregroundColor'],
          side: BorderSide(
            color: props['foregroundColor'],
            width: props['borderWidth'],
          ),
        ),
        onPressed: () {},
        child: Text(props['text']),
      );
    },
    codeBuilder: (props) {
      return '''OutlinedButton(
  style: OutlinedButton.styleFrom(
    foregroundColor: _fgColor, // ${props['foregroundColor']}
    side: BorderSide(
      color: _fgColor, 
      width: ${props['borderWidth']},
    ),
  ),
  onPressed: () {},
  child: Text('${props['text']}'),
)''';
    },
  ),
  'IconButton': WidgetSandboxConfig(
    widgetName: 'IconButton',
    properties: const [
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'iconSize',
        type: PropertyType.slider,
        defaultValue: 24.0,
        min: 12.0,
        max: 100.0,
      ),
    ],
    previewBuilder: (props) {
      return IconButton(
        icon: const Icon(Icons.favorite),
        color: props['color'],
        iconSize: props['iconSize'],
        onPressed: () {},
      );
    },
    codeBuilder: (props) {
      return '''IconButton(
  icon: const Icon(Icons.favorite),
  color: _color, // ${props['color']}
  iconSize: ${props['iconSize']},
  onPressed: () {},
)''';
    },
  ),
  'FloatingActionButton': WidgetSandboxConfig(
    widgetName: 'FloatingActionButton',
    properties: const [
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'foregroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'elevation',
        type: PropertyType.slider,
        defaultValue: 6.0,
        min: 0.0,
        max: 20.0,
      ),
    ],
    previewBuilder: (props) {
      return FloatingActionButton(
        backgroundColor: props['backgroundColor'],
        foregroundColor: props['foregroundColor'],
        elevation: props['elevation'],
        onPressed: () {},
        child: const Icon(Icons.add),
      );
    },
    codeBuilder: (props) {
      return '''FloatingActionButton(
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  foregroundColor: _fgColor, // ${props['foregroundColor']}
  elevation: ${props['elevation']},
  onPressed: () {},
  child: const Icon(Icons.add),
)''';
    },
  ),
  'PopupMenuButton': WidgetSandboxConfig(
    widgetName: 'PopupMenuButton',
    properties: const [
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
      PropertyDefinition(
        name: 'elevation',
        type: PropertyType.slider,
        defaultValue: 8.0,
        min: 0.0,
        max: 20.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.only(top: 50),
        child: PopupMenuButton<String>(
          color: props['color'],
          elevation: props['elevation'],
          icon: const Icon(Icons.more_vert, color: Colors.white),
          itemBuilder: (context) => [
            const PopupMenuItem(value: '1', child: Text('Option 1')),
            const PopupMenuItem(value: '2', child: Text('Option 2')),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''PopupMenuButton<String>(
  color: _color, // ${props['color']}
  elevation: ${props['elevation']},
  itemBuilder: (context) => [
    const PopupMenuItem(value: '1', child: Text('Option 1')),
    const PopupMenuItem(value: '2', child: Text('Option 2')),
  ],
)''';
    },
  ),
};
