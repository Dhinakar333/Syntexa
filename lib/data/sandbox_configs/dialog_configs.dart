import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> dialogConfigs = {
  'AlertDialog': WidgetSandboxConfig(
    widgetName: 'AlertDialog',
    properties: const [
      PropertyDefinition(
        name: 'title',
        type: PropertyType.textInput,
        defaultValue: 'Warning',
      ),
      PropertyDefinition(
        name: 'content',
        type: PropertyType.textInput,
        defaultValue: 'Are you sure you want to proceed?',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.black54,
        alignment: Alignment.center,
        child: AlertDialog(
          backgroundColor: props['backgroundColor'],
          title: Text(
            props['title'],
            style: const TextStyle(color: Colors.white),
          ),
          content: Text(
            props['content'],
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(onPressed: () {}, child: const Text('Cancel')),
            TextButton(onPressed: () {}, child: const Text('OK')),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''showDialog(
  context: context,
  builder: (context) => AlertDialog(
    backgroundColor: _bgColor, // ${props['backgroundColor']}
    title: Text('${props['title']}'),
    content: Text('${props['content']}'),
    actions: [
      TextButton(onPressed: (){}, child: const Text('Cancel')),
      TextButton(onPressed: (){}, child: const Text('OK')),
    ],
  ),
)''';
    },
  ),
  'SimpleDialog': WidgetSandboxConfig(
    widgetName: 'SimpleDialog',
    properties: const [
      PropertyDefinition(
        name: 'title',
        type: PropertyType.textInput,
        defaultValue: 'Select an Option',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.black54,
        alignment: Alignment.center,
        child: SimpleDialog(
          backgroundColor: props['backgroundColor'],
          title: Text(
            props['title'],
            style: const TextStyle(color: Colors.white),
          ),
          children: [
            SimpleDialogOption(
              onPressed: () {},
              child: const Text(
                'Option 1',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SimpleDialogOption(
              onPressed: () {},
              child: const Text(
                'Option 2',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''showDialog(
  context: context,
  builder: (context) => SimpleDialog(
    backgroundColor: _bgColor, // ${props['backgroundColor']}
    title: Text('${props['title']}'),
    children: [
      SimpleDialogOption(onPressed: (){}, child: const Text('Option 1')),
      SimpleDialogOption(onPressed: (){}, child: const Text('Option 2')),
    ],
  ),
)''';
    },
  ),
  'BottomSheet': WidgetSandboxConfig(
    widgetName: 'BottomSheet',
    properties: const [
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'height',
        type: PropertyType.slider,
        defaultValue: 200.0,
        min: 100.0,
        max: 400.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade900,
        alignment: Alignment.center,
        child: ElevatedButton(
          onPressed: () {},
          child: const Text('Preview is static below'),
        ),
      );
    },
    codeBuilder: (props) {
      return '''showModalBottomSheet(
  context: context,
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  builder: (context) {
    return Container(
      height: ${props['height']},
      child: Center(child: Text('Bottom Sheet Content')),
    );
  },
)''';
    },
  ),
  'SnackBar': WidgetSandboxConfig(
    widgetName: 'SnackBar',
    properties: const [
      PropertyDefinition(
        name: 'message',
        type: PropertyType.textInput,
        defaultValue: 'Action successful!',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.green,
      ),
    ],
    previewBuilder: (props) {
      // Return a button that shows a snackbar in the preview container's scaffold
      return Container(
        color: Colors.grey.shade900,
        alignment: Alignment.center,
        child: Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(props['message']),
                    backgroundColor: props['backgroundColor'],
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Show SnackBar'),
            );
          },
        ),
      );
    },
    codeBuilder: (props) {
      return '''ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('${props['message']}'),
    backgroundColor: _bgColor, // ${props['backgroundColor']}
  ),
)''';
    },
  ),
};
