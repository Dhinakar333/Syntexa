import 'package:flutter/material.dart';
import 'dart:ui' show ImageFilter;
import 'dart:math' as math;
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> paintingConfigs = {
  'Opacity': WidgetSandboxConfig(
    widgetName: 'Opacity',
    properties: const [
      PropertyDefinition(
        name: 'opacity',
        type: PropertyType.slider,
        defaultValue: 0.5,
        min: 0.0,
        max: 1.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        width: 200,
        height: 200,
        color: Colors.grey.shade900,
        alignment: Alignment.center,
        child: Opacity(
          opacity: props['opacity'],
          child: Container(width: 100, height: 100, color: Colors.blue),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Opacity(
  opacity: ${props['opacity']},
  child: Container(width: 100, height: 100, color: Colors.blue),
)''';
    },
  ),
  'Transform': WidgetSandboxConfig(
    widgetName: 'Transform',
    properties: const [
      PropertyDefinition(
        name: 'rotation',
        type: PropertyType.slider,
        defaultValue: 0.0,
        min: 0.0,
        max: 2.0,
      ), // representing 0 to 2*pi
      PropertyDefinition(
        name: 'scale',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.1,
        max: 3.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        width: 300,
        height: 300,
        color: Colors.grey.shade900,
        alignment: Alignment.center,
        child: Transform.scale(
          scale: props['scale'],
          child: Transform.rotate(
            angle: props['rotation'] * math.pi,
            child: Container(
              width: 100,
              height: 100,
              color: Colors.blue,
              child: const Center(
                child: Text('Transform', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Transform.scale(
  scale: ${props['scale']},
  child: Transform.rotate(
    angle: ${props['rotation']} * math.pi,
    child: Container(color: Colors.blue),
  ),
)''';
    },
  ),
  'ClipRRect': WidgetSandboxConfig(
    widgetName: 'ClipRRect',
    properties: const [
      PropertyDefinition(
        name: 'borderRadius',
        type: PropertyType.slider,
        defaultValue: 20.0,
        min: 0.0,
        max: 100.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        width: 200,
        height: 200,
        color: Colors.grey.shade900,
        alignment: Alignment.center,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(props['borderRadius']),
          child: Container(
            width: 150,
            height: 150,
            color: Colors.blue,
            child: const Center(child: Text('Clipped!')),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''ClipRRect(
  borderRadius: BorderRadius.circular(${props['borderRadius']}),
  child: Container(width: 150, height: 150, color: Colors.blue),
)''';
    },
  ),
  'ClipOval': WidgetSandboxConfig(
    widgetName: 'ClipOval',
    properties: const [],
    previewBuilder: (props) {
      return Container(
        width: 200,
        height: 200,
        color: Colors.grey.shade900,
        alignment: Alignment.center,
        child: ClipOval(
          child: Container(
            width: 150,
            height: 100, // Make it non-square to show oval
            color: Colors.blue,
            child: const Center(child: Text('Oval!')),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''ClipOval(
  child: Container(width: 150, height: 100, color: Colors.blue),
)''';
    },
  ),
  'BackdropFilter': WidgetSandboxConfig(
    widgetName: 'BackdropFilter',
    properties: const [
      PropertyDefinition(
        name: 'sigmaX',
        type: PropertyType.slider,
        defaultValue: 5.0,
        min: 0.0,
        max: 20.0,
      ),
      PropertyDefinition(
        name: 'sigmaY',
        type: PropertyType.slider,
        defaultValue: 5.0,
        min: 0.0,
        max: 20.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              Icons.ac_unit,
              size: 100,
              color: Colors.blue,
            ), // Background
            BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: props['sigmaX'],
                sigmaY: props['sigmaY'],
              ),
              child: Container(
                width: 150,
                height: 150,
                color: Colors.white.withValues(alpha: 0.1),
                child: const Center(
                  child: Text(
                    'Blurred!',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
    codeBuilder: (props) {
      return '''BackdropFilter(
  filter: ImageFilter.blur(sigmaX: ${props['sigmaX']}, sigmaY: ${props['sigmaY']}),
  child: Container(color: Colors.white.withOpacity(0.1)),
)''';
    },
  ),
};
