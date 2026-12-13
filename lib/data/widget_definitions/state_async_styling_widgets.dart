final Map<String, Map<String, Map<String, String>>> stateAsyncStylingWidgets = {
  "17. Accessibility": {
    "Semantics": {
      "description":
          "A widget that annotates the widget tree with a description of the meaning of the widgets. Used by accessibility tools like screen readers.",
      "syntax": """Semantics(
  label: 'Play Button',
  child: Icon(Icons.play_arrow),
)""",
    },
    "ExcludeSemantics": {
      "description":
          "A widget that excludes its subtree from the semantics tree. Useful when combining multiple widgets into one accessible unit.",
      "syntax": """ExcludeSemantics(
  child: Text('This text will be hidden from accessibility tools'),
)""",
    },
    "MergeSemantics": {
      "description":
          "A widget that merges the semantics of its descendants into a single node. Useful for combining separate widgets into one accessible unit.",
      "syntax": """MergeSemantics(
  child: Row(
    children: [
      Icon(Icons.volume_up),
      Text('Volume'),
    ],
  ),
)""",
    },
    "BlockSemantics": {
      "description":
          "A widget that prevents semantics from propagating to its ancestors. Useful when showing modal elements like dialogs.",
      "syntax": """BlockSemantics(
  child: AlertDialog(
    title: Text('Alert'),
    content: Text('Are you sure?'),
    actions: [TextButton(onPressed: () {}, child: Text('OK'))],
  ),
)""",
    },
  },
  "18. State Management": {
    "StatelessWidget": {
      "description":
          "A widget that describes part of the UI that does not depend on any mutable state.",
      "syntax": """class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('I am a StatelessWidget'),
    );
  }
}""",
    },
    "StatefulWidget": {
      "description":
          "A widget that has mutable state which can change during the lifetime of the widget.",
      "syntax": """class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int counter = 0;

  void increment() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: \$counter'),
        ElevatedButton(onPressed: increment, child: Text('Increment')),
      ],
    );
  }
}""",
    },
    "setState": {
      "description":
          "Used to tell the Flutter framework that the internal state of this object has changed.",
      "syntax": """setState(() {
  counter++;
});""",
    },
    "InheritedWidget": {
      "description":
          "A widget that allows data to be passed down the widget tree efficiently.",
      "syntax": """class MyInheritedWidget extends InheritedWidget {
  final int data;

  MyInheritedWidget({
    required this.data,
    required Widget child,
  }) : super(child: child);

  static MyInheritedWidget? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>();

  @override
  bool updateShouldNotify(MyInheritedWidget oldWidget) {
    return data != oldWidget.data;
  }
}""",
    },
    "Provider": {
      "description":
          "A wrapper around InheritedWidget to make state management simpler and scalable (requires `provider` package).",
      "syntax": """ChangeNotifierProvider(
  create: (_) => CounterModel(),
  child: MyApp(),
)

class CounterModel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
}

Consumer<CounterModel>(
  builder: (context, model, child) => Text('Count: \${model.count}'),
)""",
    },
    "ValueNotifier & ValueListenableBuilder": {
      "description": "A simple way to listen to changes in a single value.",
      "syntax": """final counter = ValueNotifier<int>(0);

ValueListenableBuilder<int>(
  valueListenable: counter,
  builder: (context, value, child) {
    return Text('Value: \$value');
  },
)

// To update:
counter.value++;""",
    },
    "Bloc": {
      "description":
          "A predictable state management library based on streams (requires `flutter_bloc` package).",
      "syntax": """BlocProvider(
  create: (_) => CounterBloc(),
  child: CounterPage(),
)

class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    on<Increment>((event, emit) => emit(state + 1));
  }
}

BlocBuilder<CounterBloc, int>(
  builder: (context, count) {
    return Text('\$count');
  },
)""",
    },
  },
  "19. Theming & Styling": {
    "Semantics": {
      "description":
          "A widget that annotates the widget tree with a description of the meaning of the widgets. Used by accessibility tools like screen readers.",
      "syntax": """Semantics(
  label: 'Play Button',
  child: Icon(Icons.play_arrow),
)""",
    },
    "ExcludeSemantics": {
      "description":
          "A widget that excludes its subtree from the semantics tree. Useful when combining multiple widgets into one accessible unit.",
      "syntax": """ExcludeSemantics(
  child: Text('This text will be hidden from accessibility tools'),
)""",
    },
    "MergeSemantics": {
      "description":
          "A widget that merges the semantics of its descendants into a single node. Useful for combining separate widgets into one accessible unit.",
      "syntax": """MergeSemantics(
  child: Row(
    children: [
      Icon(Icons.volume_up),
      Text('Volume'),
    ],
  ),
)""",
    },
    "BlockSemantics": {
      "description":
          "A widget that prevents semantics from propagating to its ancestors. Useful when showing modal elements like dialogs.",
      "syntax": """BlockSemantics(
  child: AlertDialog(
    title: Text('Alert'),
    content: Text('Are you sure?'),
    actions: [TextButton(onPressed: () {}, child: Text('OK'))],
  ),
)""",
    },
  },
  "20. Testing & Debugging": {
    "DebugBanner": {
      "description":
          "The debug banner appears in debug mode to show that the app is not in release mode. It can be turned off.",
      "syntax": """MaterialApp(
  debugShowCheckedModeBanner: false,
  home: MyHomePage(),
)""",
    },
    "Banner": {
      "description":
          "Displays a diagonal message over other widgets to indicate status (e.g., debug mode).",
      "syntax": """Banner(
  message: "DEBUG",
  location: BannerLocation.topEnd,
  color: Colors.red,
  child: MyHomePage(),
)""",
    },
    "SemanticsDebugger": {
      "description":
          "Inspects the semantics (accessibility) tree and overlays helpful debugging information on the UI.",
      "syntax": """SemanticsDebugger(
  child: MyApp(),
)""",
    },
    "WidgetInspector": {
      "description":
          "Used internally by Flutter DevTools to allow interactive widget inspection.",
      "syntax": """WidgetInspector(
  child: MyApp(),
)""",
    },
    "ErrorWidget": {
      "description":
          "Displays error messages when a build fails. You can customize the default error UI.",
      "syntax": """ErrorWidget.builder = (FlutterErrorDetails details) {
  return Center(child: Text('Oops! Something went wrong.'));
};""",
    },
    "FlutterError": {
      "description":
          "Captures errors during Flutter framework execution and reports to the console or error handler.",
      "syntax": """FlutterError.onError = (FlutterErrorDetails details) {
  FlutterError.presentError(details);
};""",
    },
    "print": {
      "description":
          "Used for logging messages to the console during development and debugging.",
      "syntax": """print('This is a debug message');""",
    },
    "assert": {
      "description":
          "Used to set up conditions that must be true during development. These checks are removed in release builds.",
      "syntax": """assert(myList.isNotEmpty, 'List should not be empty');""",
    },
  },
  "21. Async & Futures": {
    "FutureBuilder": {
      "description":
          "Builds a widget based on the latest snapshot of interaction with a `Future`. Useful for asynchronous operations.",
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
)""",
    },
    "StreamBuilder": {
      "description":
          "Builds a widget based on the latest snapshot of interaction with a `Stream`. Useful for real-time data.",
      "syntax": """StreamBuilder<int>(
  stream: counterStream(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    } else if (snapshot.hasError) {
      return Text('Error: \${snapshot.error}');
    } else {
      return Text('Count: \${snapshot.data}');
    }
  },
)""",
    },
    "AsyncSnapshot": {
      "description":
          "Represents the current state of interaction with a Future or Stream, used within `FutureBuilder` or `StreamBuilder`.",
      "syntax": """builder: (context, AsyncSnapshot<String> snapshot) {
  if (snapshot.connectionState == ConnectionState.done) {
    return Text('Done: \${snapshot.data}');
  }
  return CircularProgressIndicator();
}""",
    },
    "ConnectionState": {
      "description":
          "Indicates the connection state of an asynchronous computation (none, waiting, active, done).",
      "syntax": """if (snapshot.connectionState == ConnectionState.waiting) {
  return CircularProgressIndicator();
}""",
    },
  },
};
