final Map<String, Map<String, Map<String, String>>> layoutStructureWidgets = {
  "1. Layout": {
    "Container": {
      "description":
          "A box model that combines common painting, positioning, and sizing widgets.",
      "syntax": """Container(
  width: 100,
  height: 100,
  color: Colors.blue,
  child: Text('Hello'),
)""",
    },
    "Text": {
      "description": "A run of text with a single style.",
      "syntax": """Text(
  'Hello, Flutter!',
  style: TextStyle(fontSize: 20),
)""",
    },
    "ListView": {
      "description": "A scrollable list of widgets.",
      "syntax": """ListView(
  children: [
    Text('Item 1'),
    Text('Item 2'),
  ],
)""",
    },
    "Column": {
      "description": "Displays widgets vertically.",
      "syntax": """Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Item A'),
    Text('Item B'),
  ],
)""",
    },
    "Row": {
      "description": "Displays widgets horizontally.",
      "syntax": """Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Icon(Icons.star),
    Text('Stars'),
  ],
)""",
    },
    "Padding": {
      "description": "A widget that insets its child by the given padding.",
      "syntax": """Padding(
  padding: EdgeInsets.all(16.0),
  child: Text('Padded text'),
)""",
    },
    "Center": {
      "description": "Centers its child within itself.",
      "syntax": """Center(
  child: Text('Centered'),
)""",
    },
    "Expanded": {
      "description":
          "Expands a child of a Row, Column, or Flex so that the child fills the available space.",
      "syntax": """Expanded(
  child: Container(
    color: Colors.red,
  ),
)""",
    },
    "SizedBox": {
      "description": "A box with a specified size.",
      "syntax": """SizedBox(
  height: 50,
  width: 100,
  child: Text('Sized'),
)""",
    },
    "Align": {
      "description":
          "Aligns its child within itself and optionally sizes itself based on the child's size.",
      "syntax": """Align(
  alignment: Alignment.centerRight,
  child: Text('Aligned Right'),
)""",
    },
  },
  "5. Structure": {
    "Scaffold": {
      "description":
          "Implements the basic visual layout structure of the Material Design layout.",
      "syntax": """Scaffold(
  appBar: AppBar(title: Text('My App')),
  body: Center(child: Text('Hello World')),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: Icon(Icons.add),
  ),
)""",
    },
    "AppBar": {
      "description":
          "A Material Design app bar that can hold titles, icons, and actions.",
      "syntax": """AppBar(
  title: Text('My App'),
  actions: [
    IconButton(
      icon: Icon(Icons.settings),
      onPressed: () {},
    ),
  ],
)""",
    },
    "SafeArea": {
      "description":
          "Pads its child to avoid intrusions by the operating system (like notches or status bars).",
      "syntax": """SafeArea(
  child: Text('Inside safe area'),
)""",
    },
    "MaterialApp": {
      "description":
          "Wraps several widgets that are commonly required for material design applications.",
      "syntax": """MaterialApp(
  title: 'My App',
  theme: ThemeData(primarySwatch: Colors.blue),
  home: MyHomePage(),
)""",
    },
    "CupertinoApp": {
      "description":
          "An iOS-styled application that uses Cupertino design widgets.",
      "syntax": """CupertinoApp(
  title: 'iOS App',
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(
      middle: Text('Home'),
    ),
    child: Center(child: Text('Hello iOS')),
  ),
)""",
    },
  },
  "13. Builders": {
    "Builder": {
      "description":
          "Creates a new context for building a widget subtree. Useful for accessing ancestor context values.",
      "syntax": """Builder(
  builder: (BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        final scaffold = ScaffoldMessenger.of(context);
        scaffold.showSnackBar(SnackBar(content: Text('Hello from Builder')));
      },
      child: Text('Show SnackBar'),
    );
  },
);""",
    },
    "FutureBuilder": {
      "description":
          "Builds itself based on the latest snapshot of interaction with a Future.",
      "syntax": """FutureBuilder<String>(
  future: fetchData(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    } else if (snapshot.hasError) {
      return Text('Error: \${snapshot.error}');
    } else {
      return Text('Result: \${snapshot.data}');
    }
  },
);""",
    },
    "StreamBuilder": {
      "description":
          "Builds itself based on the latest snapshot of interaction with a Stream.",
      "syntax": """StreamBuilder<int>(
  stream: Stream.periodic(Duration(seconds: 1), (count) => count),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return Text('Count: \${snapshot.data}');
    } else {
      return CircularProgressIndicator();
    }
  },
);""",
    },
    "LayoutBuilder": {
      "description":
          "Builds a widget tree based on the parent widget's constraints.",
      "syntax": """LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth > 600) {
      return Text('Wide layout');
    } else {
      return Text('Narrow layout');
    }
  },
);""",
    },
    "AnimatedBuilder": {
      "description":
          "Rebuilds a widget tree when an animation changes. Useful for complex animations.",
      "syntax": """AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: _controller.value * 2.0 * 3.14,
      child: child,
    );
  },
  child: Icon(Icons.refresh, size: 50),
);""",
    },
    "DraggableScrollableSheet": {
      "description": "A builder that creates a draggable bottom sheet.",
      "syntax": """DraggableScrollableSheet(
  initialChildSize: 0.2,
  minChildSize: 0.1,
  maxChildSize: 0.8,
  builder: (context, scrollController) {
    return Container(
      color: Colors.blue[100],
      child: ListView.builder(
        controller: scrollController,
        itemCount: 30,
        itemBuilder: (context, index) => ListTile(title: Text('Item \$index')),
      ),
    );
  },
);""",
    },
  },
};
