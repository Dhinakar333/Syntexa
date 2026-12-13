import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> structureConfigs = {
  'Scaffold': WidgetSandboxConfig(
    widgetName: 'Scaffold',
    properties: const [
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'hasAppBar',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'hasFloatingActionButton',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 300,
        decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
        child: Scaffold(
          backgroundColor: props['backgroundColor'],
          appBar: props['hasAppBar']
              ? AppBar(title: const Text('App Bar'))
              : null,
          floatingActionButton: props['hasFloatingActionButton']
              ? FloatingActionButton(
                  onPressed: () {},
                  child: const Icon(Icons.add),
                )
              : null,
          body: const Center(
            child: Text('Scaffold Body', style: TextStyle(color: Colors.black)),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Scaffold(
  backgroundColor: _bgColor, // ${props['backgroundColor']}
${props['hasAppBar'] ? "  appBar: AppBar(title: const Text('App Bar')),\n" : ""}${props['hasFloatingActionButton'] ? "  floatingActionButton: FloatingActionButton(onPressed: (){}, child: const Icon(Icons.add)),\n" : ""}  body: const Center(child: Text('Scaffold Body')),
)''';
    },
  ),
  'AppBar': WidgetSandboxConfig(
    widgetName: 'AppBar',
    properties: const [
      PropertyDefinition(
        name: 'title',
        type: PropertyType.textInput,
        defaultValue: 'My App',
      ),
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'centerTitle',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'elevation',
        type: PropertyType.slider,
        defaultValue: 4.0,
        min: 0.0,
        max: 20.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.topCenter,
        child: AppBar(
          title: Text(props['title']),
          backgroundColor: props['backgroundColor'],
          centerTitle: props['centerTitle'],
          elevation: props['elevation'],
        ),
      );
    },
    codeBuilder: (props) {
      return '''AppBar(
  title: Text('${props['title']}'),
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  centerTitle: ${props['centerTitle']},
  elevation: ${props['elevation']},
)''';
    },
  ),
  'SafeArea': WidgetSandboxConfig(
    widgetName: 'SafeArea',
    properties: const [
      PropertyDefinition(
        name: 'top',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'bottom',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade900,
        height: 200,
        child: SafeArea(
          top: props['top'],
          bottom: props['bottom'],
          child: Container(
            color: Colors.blue,
            child: const Center(child: Text('SafeArea Content')),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''SafeArea(
  top: ${props['top']},
  bottom: ${props['bottom']},
  child: Container(
    color: Colors.blue,
    child: Center(child: Text('SafeArea Content')),
  ),
)''';
    },
  ),
  'BottomNavigationBar': WidgetSandboxConfig(
    widgetName: 'BottomNavigationBar',
    properties: const [
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'selectedItemColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'unselectedItemColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        alignment: Alignment.bottomCenter,
        height: 200,
        child: BottomNavigationBar(
          backgroundColor: props['backgroundColor'],
          selectedItemColor: props['selectedItemColor'],
          unselectedItemColor: props['unselectedItemColor'],
          currentIndex: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''BottomNavigationBar(
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  selectedItemColor: _selectedColor, // ${props['selectedItemColor']}
  unselectedItemColor: _unselectedColor, // ${props['unselectedItemColor']}
  currentIndex: 0,
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
  ],
)''';
    },
  ),
  'Drawer': WidgetSandboxConfig(
    widgetName: 'Drawer',
    properties: const [
      PropertyDefinition(
        name: 'backgroundColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.white,
      ),
      PropertyDefinition(
        name: 'elevation',
        type: PropertyType.slider,
        defaultValue: 16.0,
        min: 0.0,
        max: 24.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 300,
        alignment: Alignment.centerLeft,
        child: Drawer(
          backgroundColor: props['backgroundColor'],
          elevation: props['elevation'],
          child: ListView(
            children: const [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text('Header'),
              ),
              ListTile(title: Text('Item 1')),
              ListTile(title: Text('Item 2')),
            ],
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Drawer(
  backgroundColor: _bgColor, // ${props['backgroundColor']}
  elevation: ${props['elevation']},
  child: ListView(
    children: [
      DrawerHeader(decoration: BoxDecoration(color: Colors.blue), child: Text('Header')),
      ListTile(title: Text('Item 1')),
    ],
  ),
)''';
    },
  ),
  'TabBar': WidgetSandboxConfig(
    widgetName: 'TabBar',
    properties: const [
      PropertyDefinition(
        name: 'indicatorColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'labelColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'unselectedLabelColor',
        type: PropertyType.colorPicker,
        defaultValue: Colors.grey,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 150,
        color: Colors.grey.shade900,
        alignment: Alignment.topCenter,
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                indicatorColor: props['indicatorColor'],
                labelColor: props['labelColor'],
                unselectedLabelColor: props['unselectedLabelColor'],
                tabs: const [
                  Tab(icon: Icon(Icons.flight)),
                  Tab(icon: Icon(Icons.directions_transit)),
                  Tab(icon: Icon(Icons.directions_car)),
                ],
              ),
              const Expanded(
                child: TabBarView(
                  children: [
                    Center(
                      child: Text(
                        'Flight',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Center(
                      child: Text(
                        'Transit',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Center(
                      child: Text('Car', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''DefaultTabController(
  length: 3,
  child: TabBar(
    indicatorColor: _indicatorColor, // ${props['indicatorColor']}
    labelColor: _labelColor, // ${props['labelColor']}
    unselectedLabelColor: _unselectedColor, // ${props['unselectedLabelColor']}
    tabs: const [
      Tab(icon: Icon(Icons.flight)),
      Tab(icon: Icon(Icons.directions_transit)),
      Tab(icon: Icon(Icons.directions_car)),
    ],
  ),
)''';
    },
  ),
  'PageView': WidgetSandboxConfig(
    widgetName: 'PageView',
    properties: const [
      PropertyDefinition(
        name: 'scrollDirection',
        type: PropertyType.dropdown,
        defaultValue: 'horizontal',
        options: ['horizontal', 'vertical'],
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 250,
        color: Colors.black,
        child: PageView(
          scrollDirection: props['scrollDirection'] == 'vertical'
              ? Axis.vertical
              : Axis.horizontal,
          children: [
            Container(
              color: Colors.red,
              child: const Center(child: Text('Page 1')),
            ),
            Container(
              color: Colors.blue,
              child: const Center(child: Text('Page 2')),
            ),
            Container(
              color: Colors.green,
              child: const Center(child: Text('Page 3')),
            ),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''PageView(
  scrollDirection: Axis.${props['scrollDirection']},
  children: [
    Container(color: Colors.red),
    Container(color: Colors.blue),
    Container(color: Colors.green),
  ],
)''';
    },
  ),
};
