final Map<String, Map<String, Map<String, String>>>
navigationDialogUtilityWidgets = {
  "7. Utility": {
    "SizedBox": {
      "description": "A box with a fixed size or spacing.",
      "syntax": """SizedBox(
  height: 20,
  width: 100,
)""",
    },
    "Padding": {
      "description": "Adds padding around a widget.",
      "syntax": """Padding(
  padding: EdgeInsets.all(16.0),
  child: Text('Padded Text'),
)""",
    },
    "Align": {
      "description": "Aligns a child within itself.",
      "syntax": """Align(
  alignment: Alignment.centerRight,
  child: Text('Right Aligned'),
)""",
    },
    "Center": {
      "description": "Centers its child within itself.",
      "syntax": """Center(
  child: Text('Centered Text'),
)""",
    },
    "Visibility": {
      "description": "Shows or hides a child widget.",
      "syntax": """Visibility(
  visible: true,
  child: Text('This is visible'),
)""",
    },
    "Opacity": {
      "description": "Makes a widget partially transparent.",
      "syntax": """Opacity(
  opacity: 0.5,
  child: Text('Half Transparent'),
)""",
    },
    "Spacer": {
      "description":
          "Creates adjustable space between widgets in Flex widgets like Row or Column.",
      "syntax": """Row(
  children: [
    Icon(Icons.star),
    Spacer(),
    Text('Rating'),
  ],
)""",
    },
    "Expanded": {
      "description":
          "Expands a child of a Row, Column, or Flex to fill the available space.",
      "syntax": """Row(
  children: [
    Expanded(
      child: Text('Takes all available space'),
    ),
    Icon(Icons.star),
  ],
)""",
    },
    "Flexible": {
      "description": "Controls how a child of a Row, Column, or Flex flexes.",
      "syntax": """Row(
  children: [
    Flexible(
      child: Text('Flexible Text'),
    ),
    Icon(Icons.star),
  ],
)""",
    },
  },
  "10. Dialogs": {
    "AlertDialog": {
      "description":
          "A material design alert dialog. Can have a title, content, and actions.",
      "syntax": """showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Alert'),
    content: Text('This is an alert dialog.'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('Cancel'),
      ),
      ElevatedButton(
        onPressed: () => Navigator.pop(context),
        child: Text('OK'),
      ),
    ],
  ),
);""",
    },
    "SimpleDialog": {
      "description": "A simple dialog offers the user a set of options.",
      "syntax": """showDialog(
  context: context,
  builder: (context) => SimpleDialog(
    title: Text('Choose an option'),
    children: [
      SimpleDialogOption(
        onPressed: () => Navigator.pop(context, 'Option 1'),
        child: Text('Option 1'),
      ),
      SimpleDialogOption(
        onPressed: () => Navigator.pop(context, 'Option 2'),
        child: Text('Option 2'),
      ),
    ],
  ),
);""",
    },
    "Dialog": {
      "description":
          "The base class for all dialogs. You can create custom dialogs with this.",
      "syntax": """showDialog(
  context: context,
  builder: (context) => Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Custom Dialog', style: TextStyle(fontSize: 18)),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    ),
  ),
);""",
    },
    "BottomSheet": {
      "description":
          "A material design bottom sheet. Can be modal or persistent.",
      "syntax": """showModalBottomSheet(
  context: context,
  builder: (context) => Container(
    padding: EdgeInsets.all(16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('This is a modal bottom sheet'),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Close'),
        ),
      ],
    ),
  ),
);""",
    },
    "SnackBar": {
      "description":
          "A lightweight message with an optional action that briefly appears at the bottom.",
      "syntax": """ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('This is a snackbar'),
    action: SnackBarAction(
      label: 'Undo',
      onPressed: () {},
    ),
  ),
);""",
    },
  },
  "11. Forms": {
    "Form": {
      "description":
          "A container for form fields. Used to validate and save multiple form fields together.",
      "syntax": """final _formKey = GlobalKey<FormState>();

Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        decoration: InputDecoration(labelText: 'Name'),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your name';
          }
          return null;
        },
      ),
      ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Process data
          }
        },
        child: Text('Submit'),
      ),
    ],
  ),
);""",
    },
    "FormField": {
      "description":
          "A single form field widget that can manage its own state and validation.",
      "syntax": """FormField<String>(
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  },
  builder: (state) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextField(
        onChanged: (val) => state.didChange(val),
      ),
      if (state.hasError)
        Text(state.errorText ?? '', style: TextStyle(color: Colors.red)),
    ],
  ),
);""",
    },
    "TextFormField": {
      "description":
          "A FormField that contains a TextField. Supports validation and saving.",
      "syntax": """TextFormField(
  decoration: InputDecoration(labelText: 'Email'),
  keyboardType: TextInputType.emailAddress,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    }
    return null;
  },
);""",
    },
    "DropdownButtonFormField": {
      "description": "A FormField that contains a DropdownButton.",
      "syntax": """DropdownButtonFormField<String>(
  value: 'One',
  items: ['One', 'Two', 'Three'].map((item) {
    return DropdownMenuItem<String>(
      value: item,
      child: Text(item),
    );
  }).toList(),
  onChanged: (val) {},
  decoration: InputDecoration(labelText: 'Choose Option'),
);""",
    },
    "CheckboxFormField": {
      "description":
          "Custom FormField to manage a checkbox. (Not built-in, usually a custom implementation)",
      "syntax": """// Example of custom checkbox in a form
FormField<bool>(
  initialValue: false,
  validator: (value) {
    if (value == false) {
      return 'You must agree to continue';
    }
    return null;
  },
  builder: (state) => Column(
    children: [
      CheckboxListTile(
        title: Text("I agree to the terms"),
        value: state.value,
        onChanged: (val) => state.didChange(val),
      ),
      if (state.hasError)
        Text(state.errorText ?? '', style: TextStyle(color: Colors.red)),
    ],
  ),
);""",
    },
  },
  "12. Navigation": {
    "Navigator": {
      "description":
          "Manages a stack of Route objects with push and pop operations for screen navigation.",
      "syntax": """// Push to a new screen
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondPage()),
);

// Pop the current screen
Navigator.pop(context);""",
    },
    "MaterialPageRoute": {
      "description":
          "A route that uses a Material-style page transition. Typically used with Navigator.push.",
      "syntax": """Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondPage()),
);""",
    },
    "Routes (Named)": {
      "description":
          "Defines routes by name for organized and centralized navigation.",
      "syntax": """// In MaterialApp
MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => HomePage(),
    '/second': (context) => SecondPage(),
  },
);

// Navigate using named route
Navigator.pushNamed(context, '/second');""",
    },
    "BottomNavigationBar": {
      "description":
          "Displays a bar at the bottom for switching between views.",
      "syntax": """BottomNavigationBar(
  currentIndex: _selectedIndex,
  onTap: (index) {
    setState(() {
      _selectedIndex = index;
    });
  },
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ],
);""",
    },
    "Drawer": {
      "description":
          "A panel that slides in from the side for navigation and other actions.",
      "syntax": """Scaffold(
  drawer: Drawer(
    child: ListView(
      children: const [
        DrawerHeader(
          decoration: BoxDecoration(color: Colors.blue),
          child: Text('Menu'),
        ),
        ListTile(
          title: Text('Home'),
        ),
        ListTile(
          title: Text('Settings'),
        ),
      ],
    ),
  ),
);""",
    },
    "TabBar": {
      "description":
          "A horizontal bar of tabs for switching between pages or views.",
      "syntax": """DefaultTabController(
  length: 3,
  child: Scaffold(
    appBar: AppBar(
      bottom: const TabBar(
        tabs: [
          Tab(icon: Icon(Icons.home)),
          Tab(icon: Icon(Icons.star)),
          Tab(icon: Icon(Icons.settings)),
        ],
      ),
      title: const Text('TabBar Example'),
    ),
    body: const TabBarView(
      children: [
        Center(child: Text("Home")),
        Center(child: Text("Favorites")),
        Center(child: Text("Settings")),
      ],
    ),
  ),
);""",
    },
    "PageView": {
      "description":
          "A scrollable list of pages that can be swiped horizontally or vertically.",
      "syntax": """PageView(
  children: [
    Container(color: Colors.red),
    Container(color: Colors.green),
    Container(color: Colors.blue),
  ],
);""",
    },
  },
};
