import '../../models/learning/widget_lesson.dart';

const exerciseDefinitions = <String, List<Exercise>>{
  'Container': [
    Exercise(
      id: 'container-card',
      title: 'Create a spacious card',
      prompt:
          'Set the width to 200, the height to 120, and use 24 pixels of padding.',
      hint:
          'Edit width, height, and padding. Other properties are not assessed.',
      solution: 'Set width = 200, height = 120, and padding = 24.',
      expectedProperties: {'width': 200, 'height': 120, 'padding': 24},
    ),
  ],
  'ElevatedButton': [
    Exercise(
      id: 'button-contrast',
      title: 'Design a readable action',
      prompt:
          'Change the button label to “Continue” and increase elevation to 6.',
      hint: 'The label is the text property; elevation controls the shadow.',
      solution:
          "ElevatedButton(\n  style: ElevatedButton.styleFrom(elevation: 6),\n  onPressed: () {},\n  child: const Text('Continue'),\n)",
      expectedProperties: {'text': 'Continue', 'elevation': 6},
    ),
  ],
  'Text': [
    Exercise(
      id: 'text-hierarchy',
      title: 'Establish text hierarchy',
      prompt: 'Set the text to “Welcome” and use a font size of 28.',
      hint: 'Use the text and fontSize properties.',
      solution: "Text('Welcome', style: TextStyle(fontSize: 28))",
      expectedProperties: {'text': 'Welcome', 'fontSize': 28},
    ),
  ],
  'Padding': [
    Exercise(
      id: 'padding-breathing-room',
      title: 'Add breathing room',
      prompt: 'Set the padding to 24 logical pixels.',
      hint: 'Use the padding property.',
      solution: 'Padding(padding: EdgeInsets.all(24), child: ...)',
      expectedProperties: {'all': 24},
    ),
  ],
  'Row': [
    Exercise(
      id: 'row-spacing',
      title: 'Space a row',
      prompt: 'Set the main axis alignment to spaceBetween.',
      hint: 'Look for mainAxisAlignment in the property editor.',
      solution:
          'Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [...])',
      expectedProperties: {'mainAxisAlignment': 'spaceBetween'},
    ),
  ],
  'Column': [
    Exercise(
      id: 'column-alignment',
      title: 'Align a column',
      prompt: 'Set the cross axis alignment to start.',
      hint: 'Cross-axis alignment controls horizontal alignment in a Column.',
      solution:
          'Column(crossAxisAlignment: CrossAxisAlignment.start, children: [...])',
      expectedProperties: {'crossAxisAlignment': 'start'},
    ),
  ],
};
