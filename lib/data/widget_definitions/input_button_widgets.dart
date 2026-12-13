final Map<String, Map<String, Map<String, String>>> inputButtonWidgets = {
  "2. Buttons": {
    "ElevatedButton": {
      "description":
          "A Material Design elevated button. Use it to add depth to your interface.",
      "syntax": """ElevatedButton(
  onPressed: () {
  print('Pressed');
  },
  child: Text('Elevated'),
)""",
    },
    "TextButton": {
      "description":
          "A Material Design flat button without elevation. Typically used for less prominent actions.",
      "syntax": """TextButton(
  onPressed: () {
    print('Text button pressed');
  },
  child: Text('Text Button'),
)""",
    },
    "OutlinedButton": {
      "description": "A Material Design button with an outline border.",
      "syntax": """OutlinedButton(
  onPressed: () {
    print('Outlined button pressed');
  },
  child: Text('Outlined'),
)""",
    },
    "IconButton": {
      "description":
          "A Material Design icon button. Often used in AppBar or Toolbar.",
      "syntax": """IconButton(
  icon: Icon(Icons.thumb_up),
  onPressed: () {
    print('Icon button pressed');
  },
)""",
    },
    "FloatingActionButton": {
      "description":
          "A circular button intended for primary actions on a screen.",
      "syntax": """FloatingActionButton(
  onPressed: () {
    print('FAB pressed');
  },
  child: Icon(Icons.add),
)""",
    },
    "DropdownButton": {
      "description": "Displays a dropdown list of items and selects one item.",
      "syntax": """DropdownButton<String>(
  value: 'One',
  items: <String>['One', 'Two', 'Three'].map((String value) {
    return DropdownMenuItem<String>(
      value: value,
      child: Text(value),
    );
  }).toList(),
  onChanged: (String? newValue) {
    print(newValue);
  },
)""",
    },
    "PopupMenuButton": {
      "description":
          "Shows a menu when pressed and calls onSelected when the menu is dismissed.",
      "syntax": """PopupMenuButton<String>(
  onSelected: (String value) {
    print(value);
  },
  itemBuilder: (BuildContext context) => [
    PopupMenuItem(
      value: 'Option 1',
      child: Text('Option 1'),
    ),
    PopupMenuItem(
      value: 'Option 2',
      child: Text('Option 2'),
    ),
  ],
)""",
    },
  },
  "6. Input": {
    "TextField": {
      "description": "A basic input field for text entry.",
      "syntax": """TextField(
  decoration: InputDecoration(
    labelText: 'Enter your name',
    border: OutlineInputBorder(),
  ),
)""",
    },
    "TextFormField": {
      "description":
          "A FormField that contains a TextField and integrates with form validation.",
      "syntax": """TextFormField(
  decoration: InputDecoration(
    labelText: 'Email',
    border: OutlineInputBorder(),
  ),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email';
    }
    return null;
  },
)""",
    },
    "Checkbox": {
      "description": "A box that can be checked or unchecked.",
      "syntax": """Checkbox(
  value: true,
  onChanged: (bool? newValue) {
    // Handle change
  },
)""",
    },
    "Switch": {
      "description": "A material design switch for toggling on/off states.",
      "syntax": """Switch(
  value: true,
  onChanged: (bool newValue) {
    // Handle toggle
  },
)""",
    },
    "Radio": {
      "description": "A material design radio button.",
      "syntax": """Radio<int>(
  value: 1,
  groupValue: 1,
  onChanged: (int? newValue) {
    // Handle selection
  },
)""",
    },
    "Slider": {
      "description": "A slider to select from a range of values.",
      "syntax": """Slider(
  value: 50,
  min: 0,
  max: 100,
  onChanged: (double newValue) {
    // Handle change
  },
)""",
    },
    "DropdownButton": {
      "description": "A dropdown list of selectable items.",
      "syntax": """DropdownButton<String>(
  value: 'One',
  items: ['One', 'Two', 'Three'].map((String value) {
    return DropdownMenuItem<String>(
      value: value,
      child: Text(value),
    );
  }).toList(),
  onChanged: (String? newValue) {
    // Handle selection
  },
)""",
    },
  },
  "8. Interaction": {
    "GestureDetector": {
      "description":
          "A widget that detects gestures like taps, drags, and swipes.",
      "syntax": """GestureDetector(
  onTap: () {
    print('Tapped!');
  },
  child: Container(
    color: Colors.blue,
    padding: EdgeInsets.all(16),
    child: Text('Tap Me'),
  ),
)""",
    },
    "InkWell": {
      "description":
          "A material design ripple effect on touch (must be inside Material).",
      "syntax": """InkWell(
  onTap: () {
    print('Tapped InkWell');
  },
  child: Padding(
    padding: EdgeInsets.all(8.0),
    child: Text('Tap with Ripple'),
  ),
)""",
    },
    "Dismissible": {
      "description": "Makes a widget dismissible by swiping.",
      "syntax": """Dismissible(
  key: Key('item1'),
  onDismissed: (direction) {
    print('Item dismissed');
  },
  background: Container(color: Colors.red),
  child: ListTile(title: Text('Swipe me')),
)""",
    },
    "Draggable": {
      "description": "Makes a widget draggable across the screen.",
      "syntax": """Draggable<String>(
  data: 'Dragged!',
  child: Container(
    color: Colors.blue,
    padding: EdgeInsets.all(16),
    child: Text('Drag Me'),
  ),
  feedback: Material(
    child: Container(
      color: Colors.blueAccent,
      padding: EdgeInsets.all(16),
      child: Text('Dragging...'),
    ),
  ),
)""",
    },
    "DragTarget": {
      "description":
          "Receives data when a draggable widget is dropped onto it.",
      "syntax": """DragTarget<String>(
  builder: (context, candidateData, rejectedData) {
    return Container(
      height: 100,
      color: Colors.greenAccent,
      child: Center(child: Text('Drop Here')),
    );
  },
  onAccept: (data) {
    print('Received: \$data');
  },
)""",
    },
    "AbsorbPointer": {
      "description": "Prevents its child from receiving pointer events.",
      "syntax": """AbsorbPointer(
  absorbing: true,
  child: ElevatedButton(
    onPressed: () {
      print('This won't trigger');
    },
    child: Text('Disabled'),
  ),
)""",
    },
    "IgnorePointer": {
      "description": "Completely ignores touch events for its child.",
      "syntax": """IgnorePointer(
  ignoring: true,
  child: ElevatedButton(
    onPressed: () {
      print('Ignored!');
    },
    child: Text('Ignored Button'),
  ),
)""",
    },
  },
};
