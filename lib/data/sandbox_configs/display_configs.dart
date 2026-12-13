import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> displayConfigs = {
  'Text': WidgetSandboxConfig(
    widgetName: 'Text',
    properties: const [
      PropertyDefinition(
        name: 'text',
        type: PropertyType.textInput,
        defaultValue: 'Hello Flutter!',
      ),
      PropertyDefinition(
        name: 'fontSize',
        type: PropertyType.slider,
        defaultValue: 16.0,
        min: 8.0,
        max: 64.0,
      ),
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'fontWeight',
        type: PropertyType.dropdown,
        defaultValue: 'normal',
        options: ['normal', 'bold', 'w300', 'w500', 'w700'],
      ),
    ],
    previewBuilder: (props) {
      FontWeight fw = FontWeight.normal;
      switch (props['fontWeight']) {
        case 'bold':
          fw = FontWeight.bold;
          break;
        case 'w300':
          fw = FontWeight.w300;
          break;
        case 'w500':
          fw = FontWeight.w500;
          break;
        case 'w700':
          fw = FontWeight.w700;
          break;
      }
      return Text(
        props['text'],
        style: TextStyle(
          fontSize: props['fontSize'],
          color: props['color'],
          fontWeight: fw,
        ),
      );
    },
    codeBuilder: (props) {
      return '''Text(
  '${props['text']}',
  style: TextStyle(
    fontSize: ${props['fontSize']},
    color: _color, // ${props['color']}
    fontWeight: FontWeight.${props['fontWeight']},
  ),
)''';
    },
  ),
  'Card': WidgetSandboxConfig(
    widgetName: 'Card',
    properties: const [
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
      PropertyDefinition(
        name: 'elevation',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.0,
        max: 20.0,
      ),
      PropertyDefinition(
        name: 'borderRadius',
        type: PropertyType.slider,
        defaultValue: 4.0,
        min: 0.0,
        max: 50.0,
      ),
    ],
    previewBuilder: (props) {
      return Card(
        color: props['color'],
        elevation: props['elevation'],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(props['borderRadius']),
        ),
        child: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Card Content', style: TextStyle(color: Colors.white)),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Card(
  color: _color, // ${props['color']}
  elevation: ${props['elevation']},
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(${props['borderRadius']}),
  ),
  child: const Padding(
    padding: EdgeInsets.all(16.0),
    child: Text('Card Content'),
  ),
)''';
    },
  ),
  'Divider': WidgetSandboxConfig(
    widgetName: 'Divider',
    properties: const [
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
      PropertyDefinition(
        name: 'thickness',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.0,
        max: 20.0,
      ),
      PropertyDefinition(
        name: 'indent',
        type: PropertyType.slider,
        defaultValue: 0.0,
        min: 0.0,
        max: 100.0,
      ),
      PropertyDefinition(
        name: 'endIndent',
        type: PropertyType.slider,
        defaultValue: 0.0,
        min: 0.0,
        max: 100.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.black,
        width: 300,
        height: 100,
        child: Center(
          child: Divider(
            color: props['color'],
            thickness: props['thickness'],
            indent: props['indent'],
            endIndent: props['endIndent'],
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Divider(
  color: _color, // ${props['color']}
  thickness: ${props['thickness']},
  indent: ${props['indent']},
  endIndent: ${props['endIndent']},
)''';
    },
  ),
  'Chip': WidgetSandboxConfig(
    widgetName: 'Chip',
    properties: const [
      PropertyDefinition(
        name: 'label',
        type: PropertyType.textInput,
        defaultValue: 'My Chip',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
    ],
    previewBuilder: (props) {
      return Chip(
        label: Text(props['label']),
        backgroundColor: props['backgroundColor'],
      );
    },
    codeBuilder: (props) {
      return '''Chip(
  label: Text('${props['label']}'),
  backgroundColor: _bgColor, // ${props['backgroundColor']}
)''';
    },
  ),
  'CircleAvatar': WidgetSandboxConfig(
    widgetName: 'CircleAvatar',
    properties: const [
      PropertyDefinition(
        name: 'radius',
        type: PropertyType.slider,
        defaultValue: 20.0,
        min: 10.0,
        max: 100.0,
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'text',
        type: PropertyType.textInput,
        defaultValue: 'A',
      ),
    ],
    previewBuilder: (props) {
      return CircleAvatar(
        radius: props['radius'],
        backgroundColor: props['backgroundColor'],
        child: Text(props['text'], style: const TextStyle(color: Colors.white)),
      );
    },
    codeBuilder: (props) {
      return '''CircleAvatar(
  radius: ${props['radius']},
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  child: Text('${props['text']}'),
)''';
    },
  ),
  'RichText': WidgetSandboxConfig(
    widgetName: 'RichText',
    properties: const [
      PropertyDefinition(
        name: 'baseColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'highlightColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
    ],
    previewBuilder: (props) {
      return RichText(
        text: TextSpan(
          text: 'Hello ',
          style: TextStyle(color: props['baseColor'], fontSize: 24),
          children: <TextSpan>[
            TextSpan(
              text: 'bold',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: props['highlightColor'],
              ),
            ),
            const TextSpan(text: ' world!'),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''RichText(
  text: TextSpan(
    text: 'Hello ',
    style: TextStyle(color: _baseColor, fontSize: 24), // ${props['baseColor']}
    children: <TextSpan>[
      TextSpan(text: 'bold', style: TextStyle(fontWeight: FontWeight.bold, color: _hiColor)), // ${props['highlightColor']}
      const TextSpan(text: ' world!'),
    ],
  ),
)''';
    },
  ),
  'Tooltip': WidgetSandboxConfig(
    widgetName: 'Tooltip',
    properties: const [
      PropertyDefinition(
        name: 'message',
        type: PropertyType.textInput,
        defaultValue: 'I am a tooltip',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.black87,
      ),
    ],
    previewBuilder: (props) {
      return Tooltip(
        message: props['message'],
        decoration: BoxDecoration(
          color: props['backgroundColor'],
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Icon(Icons.info, size: 50, color: Colors.white),
      );
    },
    codeBuilder: (props) {
      return '''Tooltip(
  message: '${props['message']}',
  decoration: BoxDecoration(
    color: _bgColor, // ${props['backgroundColor']}
    borderRadius: BorderRadius.circular(4),
  ),
  child: Icon(Icons.info, size: 50),
)''';
    },
  ),
  'Badge': WidgetSandboxConfig(
    widgetName: 'Badge',
    properties: const [
      PropertyDefinition(
        name: 'label',
        type: PropertyType.textInput,
        defaultValue: '3',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.red,
      ),
    ],
    previewBuilder: (props) {
      return Badge(
        label: Text(props['label']),
        backgroundColor: props['backgroundColor'],
        child: const Icon(Icons.shopping_cart, size: 50, color: Colors.white),
      );
    },
    codeBuilder: (props) {
      return '''Badge(
  label: Text('${props['label']}'),
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  child: Icon(Icons.shopping_cart, size: 50),
)''';
    },
  ),
  'ListTile': WidgetSandboxConfig(
    widgetName: 'ListTile',
    properties: const [
      PropertyDefinition(
        name: 'title',
        type: PropertyType.textInput,
        defaultValue: 'My Title',
      ),
      PropertyDefinition(
        name: 'subtitle',
        type: PropertyType.textInput,
        defaultValue: 'My Subtitle',
      ),
      PropertyDefinition(
        name: 'hasLeading',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade900,
        child: ListTile(
          leading: props['hasLeading']
              ? const Icon(Icons.person, color: Colors.white)
              : null,
          title: Text(
            props['title'],
            style: const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            props['subtitle'],
            style: const TextStyle(color: Colors.white70),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white,
            size: 16,
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''ListTile(
${props['hasLeading'] ? "  leading: Icon(Icons.person),\n" : ""}  title: Text('${props['title']}'),
  subtitle: Text('${props['subtitle']}'),
  trailing: Icon(Icons.arrow_forward_ios, size: 16),
)''';
    },
  ),
};
