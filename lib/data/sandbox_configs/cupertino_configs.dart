import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> cupertinoConfigs = {
  'CupertinoButton': WidgetSandboxConfig(
    widgetName: 'CupertinoButton',
    properties: const [
      PropertyDefinition(
        name: 'text',
        type: PropertyType.textInput,
        defaultValue: 'Press Me',
      ),
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: CupertinoColors.activeBlue,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: CupertinoButton(
          color: props['color'],
          onPressed: () {},
          child: Text(props['text']),
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoButton(
  color: _color, // ${props['color']}
  onPressed: () {},
  child: Text('${props['text']}'),
)''';
    },
  ),
  'CupertinoSwitch': WidgetSandboxConfig(
    widgetName: 'CupertinoSwitch',
    properties: const [
      PropertyDefinition(
        name: 'value',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'activeColor',
        type: PropertyType.colorPicker,
        defaultValue: CupertinoColors.activeGreen,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: CupertinoSwitch(
          value: props['value'],
          activeTrackColor: props['activeColor'],
          onChanged: (val) {},
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoSwitch(
  value: ${props['value']},
  activeColor: _activeColor, // ${props['activeColor']}
  onChanged: (val) {},
)''';
    },
  ),
  'CupertinoSlider': WidgetSandboxConfig(
    widgetName: 'CupertinoSlider',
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
        defaultValue: CupertinoColors.activeBlue,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: CupertinoSlider(
          value: props['value'],
          min: 0.0,
          max: 100.0,
          activeColor: props['activeColor'],
          onChanged: (val) {},
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoSlider(
  value: ${props['value']},
  min: 0.0,
  max: 100.0,
  activeColor: _activeColor, // ${props['activeColor']}
  onChanged: (val) {},
)''';
    },
  ),
  'CupertinoActivityIndicator': WidgetSandboxConfig(
    widgetName: 'CupertinoActivityIndicator',
    properties: const [
      PropertyDefinition(
        name: 'radius',
        type: PropertyType.slider,
        defaultValue: 15.0,
        min: 5.0,
        max: 50.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: CupertinoActivityIndicator(radius: props['radius']),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoActivityIndicator(
  radius: ${props['radius']},
)''';
    },
  ),
  'CupertinoPageScaffold': WidgetSandboxConfig(
    widgetName: 'CupertinoPageScaffold',
    properties: const [
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: CupertinoColors.white,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 300,
        decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
        child: CupertinoPageScaffold(
          backgroundColor: props['backgroundColor'],
          navigationBar: const CupertinoNavigationBar(middle: Text('iOS App')),
          child: const Center(
            child: Text(
              'Content',
              style: TextStyle(color: CupertinoColors.black),
            ),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoPageScaffold(
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  navigationBar: CupertinoNavigationBar(middle: Text('iOS App')),
  child: Center(child: Text('Content')),
)''';
    },
  ),
  'CupertinoNavigationBar': WidgetSandboxConfig(
    widgetName: 'CupertinoNavigationBar',
    properties: const [
      PropertyDefinition(
        name: 'middleText',
        type: PropertyType.textInput,
        defaultValue: 'Title',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: CupertinoColors.systemGrey,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 150,
        alignment: Alignment.topCenter,
        child: CupertinoNavigationBar(
          middle: Text(props['middleText']),
          backgroundColor: props['backgroundColor'],
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoNavigationBar(
  middle: Text('${props['middleText']}'),
  backgroundColor: _bgColor, // ${props['backgroundColor']}
)''';
    },
  ),
  'CupertinoAlertDialog': WidgetSandboxConfig(
    widgetName: 'CupertinoAlertDialog',
    properties: const [
      PropertyDefinition(
        name: 'title',
        type: PropertyType.textInput,
        defaultValue: 'Warning',
      ),
      PropertyDefinition(
        name: 'content',
        type: PropertyType.textInput,
        defaultValue: 'Action cannot be undone.',
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 250,
        alignment: Alignment.center,
        child: CupertinoAlertDialog(
          title: Text(props['title']),
          content: Text(props['content']),
          actions: [
            CupertinoDialogAction(child: const Text('No'), onPressed: () {}),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: const Text('Yes'),
              onPressed: () {},
            ),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoAlertDialog(
  title: Text('${props['title']}'),
  content: Text('${props['content']}'),
  actions: [
    CupertinoDialogAction(child: Text('No'), onPressed: (){}),
    CupertinoDialogAction(isDestructiveAction: true, child: Text('Yes'), onPressed: (){}),
  ],
)''';
    },
  ),
  'CupertinoTextField': WidgetSandboxConfig(
    widgetName: 'CupertinoTextField',
    properties: const [
      PropertyDefinition(
        name: 'placeholder',
        type: PropertyType.textInput,
        defaultValue: 'Enter text here...',
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 100,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: CupertinoTextField(
          placeholder: props['placeholder'],
          style: const TextStyle(color: Colors.white),
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoTextField(
  placeholder: '${props['placeholder']}',
)''';
    },
  ),
  'CupertinoPicker': WidgetSandboxConfig(
    widgetName: 'CupertinoPicker',
    properties: const [
      PropertyDefinition(
        name: 'itemExtent',
        type: PropertyType.slider,
        defaultValue: 32.0,
        min: 20.0,
        max: 100.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        color: CupertinoColors.white,
        child: CupertinoPicker(
          itemExtent: props['itemExtent'],
          onSelectedItemChanged: (int index) {},
          children: List<Widget>.generate(10, (int index) {
            return const Center(
              child: Text(
                'Item \$index',
                style: TextStyle(color: CupertinoColors.black),
              ),
            );
          }),
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoPicker(
  itemExtent: ${props['itemExtent']},
  onSelectedItemChanged: (int index) {},
  children: List<Widget>.generate(10, (int index) {
    return Center(child: Text('Item \$index'));
  }),
)''';
    },
  ),
  'CupertinoDatePicker': WidgetSandboxConfig(
    widgetName: 'CupertinoDatePicker',
    properties: const [
      PropertyDefinition(
        name: 'mode',
        type: PropertyType.dropdown,
        defaultValue: 'date',
        options: ['date', 'time', 'dateAndTime'],
      ),
    ],
    previewBuilder: (props) {
      CupertinoDatePickerMode mode = CupertinoDatePickerMode.date;
      if (props['mode'] == 'time') mode = CupertinoDatePickerMode.time;
      if (props['mode'] == 'dateAndTime') {
        mode = CupertinoDatePickerMode.dateAndTime;
      }
      return Container(
        height: 200,
        color: CupertinoColors.white,
        child: CupertinoDatePicker(
          mode: mode,
          onDateTimeChanged: (DateTime newDateTime) {},
        ),
      );
    },
    codeBuilder: (props) {
      return '''CupertinoDatePicker(
  mode: CupertinoDatePickerMode.${props['mode']},
  onDateTimeChanged: (DateTime newDateTime) {},
)''';
    },
  ),
};
