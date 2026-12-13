import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> inputConfigs = {
  'Checkbox': WidgetSandboxConfig(
    widgetName: 'Checkbox',
    properties: const [
      PropertyDefinition(
        name: 'value',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'activeColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'checkColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
    ],
    previewBuilder: (props) {
      return Checkbox(
        value: props['value'],
        activeColor: props['activeColor'],
        checkColor: props['checkColor'],
        onChanged: (val) {},
      );
    },
    codeBuilder: (props) {
      return '''Checkbox(
  value: ${props['value']},
  activeColor: _activeColor, // ${props['activeColor']}
  checkColor: _checkColor, // ${props['checkColor']}
  onChanged: (val) {},
)''';
    },
  ),
  'Switch': WidgetSandboxConfig(
    widgetName: 'Switch',
    properties: const [
      PropertyDefinition(
        name: 'value',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'activeColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
    ],
    previewBuilder: (props) {
      return Switch(
        value: props['value'],
        // ignore: deprecated_member_use
        activeColor: props['activeColor'],
        onChanged: (val) {},
      );
    },
    codeBuilder: (props) {
      return '''Switch(
  value: ${props['value']},
  activeColor: _activeColor, // ${props['activeColor']}
  onChanged: (val) {},
)''';
    },
  ),
  'Slider': WidgetSandboxConfig(
    widgetName: 'Slider',
    properties: const [
      PropertyDefinition(
        name: 'value',
        type: PropertyType.slider,
        defaultValue: 50.0,
        min: 0.0,
        max: 100.0,
      ),
      PropertyDefinition(
        name: 'activeColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'inactiveColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
    ],
    previewBuilder: (props) {
      return Slider(
        value: props['value'],
        min: 0,
        max: 100,
        activeColor: props['activeColor'],
        inactiveColor: props['inactiveColor'],
        onChanged: (val) {},
      );
    },
    codeBuilder: (props) {
      return '''Slider(
  value: ${props['value']},
  min: 0,
  max: 100,
  activeColor: _activeColor, // ${props['activeColor']}
  inactiveColor: _inactiveColor, // ${props['inactiveColor']}
  onChanged: (val) {},
)''';
    },
  ),
  'TextField': WidgetSandboxConfig(
    widgetName: 'TextField',
    properties: const [
      PropertyDefinition(
        name: 'hintText',
        type: PropertyType.textInput,
        defaultValue: 'Enter text here...',
      ),
      PropertyDefinition(
        name: 'obscureText',
        type: PropertyType.toggle,
        defaultValue: false,
      ),
      PropertyDefinition(
        name: 'filled',
        type: PropertyType.toggle,
        defaultValue: false,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.black,
        padding: const EdgeInsets.all(20),
        child: Material(
          color: Colors.transparent,
          child: TextField(
            obscureText: props['obscureText'],
            decoration: InputDecoration(
              hintText: props['hintText'],
              filled: props['filled'],
              fillColor: Colors.grey.shade800,
              border: const OutlineInputBorder(),
              hintStyle: const TextStyle(color: Colors.white54),
            ),
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''TextField(
  obscureText: ${props['obscureText']},
  decoration: InputDecoration(
    hintText: '${props['hintText']}',
    filled: ${props['filled']},
    border: OutlineInputBorder(),
  ),
)''';
    },
  ),
  'Radio': WidgetSandboxConfig(
    widgetName: 'Radio',
    properties: const [
      PropertyDefinition(
        name: 'activeColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
    ],
    previewBuilder: (props) {
      return Radio<int>(
        value: 1,
        // ignore: deprecated_member_use
        groupValue: 1,
        activeColor: props['activeColor'],
        // ignore: deprecated_member_use
        onChanged: (val) {},
      );
    },
    codeBuilder: (props) {
      return '''Radio<int>(
  value: 1,
  groupValue: 1,
  activeColor: _activeColor, // ${props['activeColor']}
  onChanged: (val) {},
)''';
    },
  ),
  'DropdownButton': WidgetSandboxConfig(
    widgetName: 'DropdownButton',
    properties: const [
      PropertyDefinition(
        name: 'dropdownColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
      PropertyDefinition(
        name: 'iconSize',
        type: PropertyType.slider,
        defaultValue: 24.0,
        min: 10.0,
        max: 50.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.black,
        padding: const EdgeInsets.all(20),
        child: DropdownButton<String>(
          value: 'Option 1',
          dropdownColor: props['dropdownColor'],
          iconSize: props['iconSize'],
          items: const [
            DropdownMenuItem(
              value: 'Option 1',
              child: Text('Option 1', style: TextStyle(color: Colors.white)),
            ),
            DropdownMenuItem(
              value: 'Option 2',
              child: Text('Option 2', style: TextStyle(color: Colors.white)),
            ),
          ],
          onChanged: (val) {},
        ),
      );
    },
    codeBuilder: (props) {
      return '''DropdownButton<String>(
  value: 'Option 1',
  dropdownColor: _dropdownColor, // ${props['dropdownColor']}
  iconSize: ${props['iconSize']},
  items: const [
    DropdownMenuItem(value: 'Option 1', child: Text('Option 1')),
    DropdownMenuItem(value: 'Option 2', child: Text('Option 2')),
  ],
  onChanged: (val) {},
)''';
    },
  ),
};
