import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> listGridConfigs = {
  'ListView': WidgetSandboxConfig(
    widgetName: 'ListView',
    properties: const [
      PropertyDefinition(
        name: 'scrollDirection',
        type: PropertyType.dropdown,
        defaultValue: 'vertical',
        options: ['vertical', 'horizontal'],
      ),
      PropertyDefinition(
        name: 'reverse',
        type: PropertyType.toggle,
        defaultValue: false,
      ),
    ],
    previewBuilder: (props) {
      Axis dir = props['scrollDirection'] == 'horizontal'
          ? Axis.horizontal
          : Axis.vertical;
      return Container(
        height: 250,
        color: Colors.grey.shade900,
        child: ListView.builder(
          scrollDirection: dir,
          reverse: props['reverse'],
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.all(8.0),
              width: 100,
              height: 50,
              color: Colors.blue,
              child: const Center(
                child: Text(
                  'Item \$index',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          },
        ),
      );
    },
    codeBuilder: (props) {
      return '''ListView.builder(
  scrollDirection: Axis.${props['scrollDirection']},
  reverse: ${props['reverse']},
  itemCount: 10,
  itemBuilder: (context, index) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      color: Colors.blue,
      child: Center(child: Text('Item \$index')),
    );
  },
)''';
    },
  ),
  'GridView': WidgetSandboxConfig(
    widgetName: 'GridView',
    properties: const [
      PropertyDefinition(
        name: 'crossAxisCount',
        type: PropertyType.slider,
        defaultValue: 2.0,
        min: 1.0,
        max: 5.0,
      ),
      PropertyDefinition(
        name: 'crossAxisSpacing',
        type: PropertyType.slider,
        defaultValue: 4.0,
        min: 0.0,
        max: 20.0,
      ),
      PropertyDefinition(
        name: 'mainAxisSpacing',
        type: PropertyType.slider,
        defaultValue: 4.0,
        min: 0.0,
        max: 20.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 250,
        color: Colors.grey.shade900,
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: (props['crossAxisCount'] as double).toInt(),
            crossAxisSpacing: props['crossAxisSpacing'],
            mainAxisSpacing: props['mainAxisSpacing'],
          ),
          itemCount: 12,
          itemBuilder: (context, index) {
            return Container(
              color: Colors.green,
              child: const Center(
                child: Text(
                  'Grid \$index',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          },
        ),
      );
    },
    codeBuilder: (props) {
      return '''GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: ${(props['crossAxisCount'] as double).toInt()},
    crossAxisSpacing: ${props['crossAxisSpacing']},
    mainAxisSpacing: ${props['mainAxisSpacing']},
  ),
  itemCount: 12,
  itemBuilder: (context, index) {
    return Container(
      color: Colors.green,
      child: Center(child: Text('Grid \$index')),
    );
  },
)''';
    },
  ),
  'SingleChildScrollView': WidgetSandboxConfig(
    widgetName: 'SingleChildScrollView',
    properties: const [
      PropertyDefinition(
        name: 'scrollDirection',
        type: PropertyType.dropdown,
        defaultValue: 'vertical',
        options: ['vertical', 'horizontal'],
      ),
    ],
    previewBuilder: (props) {
      Axis dir = props['scrollDirection'] == 'horizontal'
          ? Axis.horizontal
          : Axis.vertical;
      return Container(
        height: 150,
        width: 300,
        color: Colors.grey.shade900,
        child: SingleChildScrollView(
          scrollDirection: dir,
          child: dir == Axis.vertical
              ? Column(
                  children: List.generate(
                    10,
                    (i) => const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Text Line \$i',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                )
              : Row(
                  children: List.generate(
                    10,
                    (i) => const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Text Item \$i',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''SingleChildScrollView(
  scrollDirection: Axis.${props['scrollDirection']},
  child: ${props['scrollDirection'] == 'vertical' ? 'Column' : 'Row'}(
    children: [
      Text('Item 1'),
      Text('Item 2'),
      // ...
    ],
  ),
)''';
    },
  ),
  'Scrollbar': WidgetSandboxConfig(
    widgetName: 'Scrollbar',
    properties: const [
      PropertyDefinition(
        name: 'thickness',
        type: PropertyType.slider,
        defaultValue: 8.0,
        min: 2.0,
        max: 20.0,
      ),
      PropertyDefinition(
        name: 'radius',
        type: PropertyType.slider,
        defaultValue: 4.0,
        min: 0.0,
        max: 10.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        color: Colors.grey.shade900,
        child: Scrollbar(
          thickness: props['thickness'],
          radius: Radius.circular(props['radius']),
          child: ListView.builder(
            itemCount: 20,
            itemBuilder: (context, index) => const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Item \$index',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Scrollbar(
  thickness: ${props['thickness']},
  radius: Radius.circular(${props['radius']}),
  child: ListView(
    children: [ /* ... */ ],
  ),
)''';
    },
  ),
};
