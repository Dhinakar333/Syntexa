final Map<String, Map<String, Map<String, String>>> cupertinoWidgets = {
  "23. Cupertino Widgets": {
    "CupertinoApp": {
      "description":
          "An iOS-style application wrapper that defines the app’s structure and themes.",
      "syntax": """CupertinoApp(
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(
      middle: Text('Home'),
    ),
    child: Center(child: Text('Hello iOS')),
  ),
);""",
    },
    "CupertinoPageScaffold": {
      "description":
          "An iOS-style page layout with navigation bar and content area.",
      "syntax": """CupertinoPageScaffold(
  navigationBar: CupertinoNavigationBar(
    middle: Text('Page Title'),
  ),
  child: Center(child: Text('Page Content')),
);""",
    },
    "CupertinoNavigationBar": {
      "description":
          "An iOS-style navigation bar with a middle title and optional leading/trailing widgets.",
      "syntax": """CupertinoNavigationBar(
  middle: Text('Cupertino App'),
);""",
    },
    "CupertinoButton": {
      "description":
          "An iOS-style button that responds to touches by filling with color.",
      "syntax": """CupertinoButton(
  color: CupertinoColors.activeBlue,
  child: Text('Press'),
  onPressed: () {},
);""",
    },
    "CupertinoActivityIndicator": {
      "description": "An iOS-style activity spinner.",
      "syntax": """CupertinoActivityIndicator(
  radius: 15,
);""",
    },
    "CupertinoAlertDialog": {
      "description":
          "An iOS-style alert dialog with title, content, and actions.",
      "syntax": """CupertinoAlertDialog(
  title: Text('Alert'),
  content: Text('This is an alert dialog'),
  actions: [
    CupertinoDialogAction(child: Text('Cancel'), onPressed: () {}),
    CupertinoDialogAction(child: Text('OK'), onPressed: () {}),
  ],
);""",
    },
    "CupertinoDialog": {
      "description": "An iOS-style dialog popup.",
      "syntax": """showCupertinoDialog(
  context: context,
  builder: (_) => CupertinoAlertDialog(
    title: Text('Notice'),
    content: Text('iOS styled alert'),
    actions: [
      CupertinoDialogAction(child: Text('Close'), onPressed: () {}),
    ],
  ),
);""",
    },
    "CupertinoPicker": {
      "description": "An iOS-style picker for selecting values by scrolling.",
      "syntax": """CupertinoPicker(
  itemExtent: 32.0,
  onSelectedItemChanged: (int index) {},
  children: List.generate(10, (i) => Text('Item \$i')),
);""",
    },
    "CupertinoDatePicker": {
      "description": "An iOS-style date picker widget.",
      "syntax": """CupertinoDatePicker(
  mode: CupertinoDatePickerMode.date,
  onDateTimeChanged: (DateTime newDate) {},
);""",
    },
    "CupertinoSlider": {
      "description":
          "An iOS-style slider control for selecting a value from a range.",
      "syntax": """CupertinoSlider(
  value: _value,
  min: 0.0,
  max: 100.0,
  onChanged: (double newValue) {
    setState(() => _value = newValue);
  },
);""",
    },
    "CupertinoSwitch": {
      "description": "An iOS-style switch used for toggling on/off states.",
      "syntax": """CupertinoSwitch(
  value: _switchValue,
  onChanged: (bool value) {
    setState(() => _switchValue = value);
  },
);""",
    },
    "CupertinoTextField": {
      "description": "An iOS-style text input field.",
      "syntax": """CupertinoTextField(
  placeholder: 'Enter text',
  controller: _controller,
);""",
    },
    "CupertinoTabBar": {
      "description": "An iOS-style bottom tab bar.",
      "syntax": """CupertinoTabBar(
  items: [
    BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings), label: 'Settings'),
  ],
);""",
    },
    "CupertinoTabScaffold": {
      "description": "An iOS-style scaffold with tab bar and content area.",
      "syntax": """CupertinoTabScaffold(
  tabBar: CupertinoTabBar(
    items: [
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings), label: 'Settings'),
    ],
  ),
  tabBuilder: (context, index) {
    return CupertinoTabView(
      builder: (context) {
        return CupertinoPageScaffold(
          child: Center(child: Text('Tab \$index')),
        );
      },
    );
  },
);""",
    },
  },
};
