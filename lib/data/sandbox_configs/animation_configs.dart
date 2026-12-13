import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> animationConfigs = {
  'AnimatedContainer': WidgetSandboxConfig(
    widgetName: 'AnimatedContainer',
    properties: const [
      PropertyDefinition(
        name: 'width',
        type: PropertyType.slider,
        defaultValue: 100.0,
        min: 50.0,
        max: 250.0,
      ),
      PropertyDefinition(
        name: 'height',
        type: PropertyType.slider,
        defaultValue: 100.0,
        min: 50.0,
        max: 250.0,
      ),
      PropertyDefinition(
        name: 'color',
        type: PropertyType.colorPicker,
        defaultValue: Colors.blue,
      ),
      PropertyDefinition(
        name: 'borderRadius',
        type: PropertyType.slider,
        defaultValue: 0.0,
        min: 0.0,
        max: 125.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 300,
        alignment: Alignment.center,
        color: Colors.grey.shade900,
        child: AnimatedContainer(
          duration: const Duration(seconds: 1),
          curve: Curves.easeInOut,
          width: props['width'],
          height: props['height'],
          decoration: BoxDecoration(
            color: props['color'],
            borderRadius: BorderRadius.circular(props['borderRadius']),
          ),
          child: const Center(
            child: Text('Animate Me!', style: TextStyle(color: Colors.white)),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''AnimatedContainer(
  duration: const Duration(seconds: 1),
  curve: Curves.easeInOut,
  width: ${props['width']},
  height: ${props['height']},
  decoration: BoxDecoration(
    color: _color, // ${props['color']}
    borderRadius: BorderRadius.circular(${props['borderRadius']}),
  ),
  child: const Center(child: Text('Animate Me!')),
)''';
    },
  ),
  'AnimatedOpacity': WidgetSandboxConfig(
    widgetName: 'AnimatedOpacity',
    properties: const [
      PropertyDefinition(
        name: 'opacity',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.0,
        max: 1.0,
      ),
      PropertyDefinition(
        name: 'duration',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.1,
        max: 5.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        color: Colors.grey.shade900,
        child: AnimatedOpacity(
          opacity: props['opacity'],
          duration: Duration(milliseconds: (props['duration'] * 1000).toInt()),
          child: Container(
            width: 150,
            height: 150,
            color: Colors.blue,
            child: const Center(
              child: Text('Fade Me', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''AnimatedOpacity(
  opacity: ${props['opacity']},
  duration: Duration(milliseconds: ${(props['duration'] * 1000).toInt()}),
  child: Container(width: 150, height: 150, color: Colors.blue),
)''';
    },
  ),
  'AnimatedCrossFade': WidgetSandboxConfig(
    widgetName: 'AnimatedCrossFade',
    properties: const [
      PropertyDefinition(
        name: 'showFirst',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'duration',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.1,
        max: 5.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        color: Colors.grey.shade900,
        child: AnimatedCrossFade(
          firstChild: Container(
            width: 150,
            height: 150,
            color: Colors.blue,
            child: const Center(
              child: Text('First', style: TextStyle(color: Colors.white)),
            ),
          ),
          secondChild: Container(
            width: 150,
            height: 150,
            color: Colors.red,
            child: const Center(
              child: Text('Second', style: TextStyle(color: Colors.white)),
            ),
          ),
          crossFadeState: props['showFirst']
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,
          duration: Duration(milliseconds: (props['duration'] * 1000).toInt()),
        ),
      );
    },
    codeBuilder: (props) {
      return '''AnimatedCrossFade(
  firstChild: Container(width: 150, height: 150, color: Colors.blue),
  secondChild: Container(width: 150, height: 150, color: Colors.red),
  crossFadeState: ${props['showFirst'] ? 'CrossFadeState.showFirst' : 'CrossFadeState.showSecond'},
  duration: Duration(milliseconds: ${(props['duration'] * 1000).toInt()}),
)''';
    },
  ),
  'AnimatedSwitcher': WidgetSandboxConfig(
    widgetName: 'AnimatedSwitcher',
    properties: const [
      PropertyDefinition(
        name: 'showFirst',
        type: PropertyType.toggle,
        defaultValue: true,
      ),
      PropertyDefinition(
        name: 'duration',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.1,
        max: 5.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        color: Colors.grey.shade900,
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: (props['duration'] * 1000).toInt()),
          child: props['showFirst']
              ? Container(
                  key: const ValueKey(1),
                  width: 100,
                  height: 100,
                  color: Colors.blue,
                  child: const Center(
                    child: Text(
                      '1',
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ),
                )
              : Container(
                  key: const ValueKey(2),
                  width: 150,
                  height: 150,
                  color: Colors.red,
                  child: const Center(
                    child: Text(
                      '2',
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ),
                ),
        ),
      );
    },
    codeBuilder: (props) {
      return '''AnimatedSwitcher(
  duration: Duration(milliseconds: ${(props['duration'] * 1000).toInt()}),
  child: ${props['showFirst'] ? "Container(key: ValueKey(1), color: Colors.blue)" : "Container(key: ValueKey(2), color: Colors.red)"},
)''';
    },
  ),
  'ScaleTransition': WidgetSandboxConfig(
    widgetName: 'ScaleTransition',
    properties: const [
      PropertyDefinition(
        name: 'scale',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.1,
        max: 3.0,
      ),
    ],
    previewBuilder: (props) {
      // Mocking the explicit animation using TweenAnimationBuilder for the sandbox
      return Container(
        height: 200,
        alignment: Alignment.center,
        color: Colors.grey.shade900,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 1.0, end: props['scale']),
          duration: const Duration(milliseconds: 500),
          builder: (context, value, child) {
            return Transform.scale(scale: value, child: child);
          },
          child: const Icon(Icons.star, size: 50, color: Colors.blue),
        ),
      );
    },
    codeBuilder: (props) {
      return '''ScaleTransition(
  scale: _animationController, // Mocked in preview
  child: Icon(Icons.star, size: 50, color: Colors.blue),
)''';
    },
  ),
  'RotationTransition': WidgetSandboxConfig(
    widgetName: 'RotationTransition',
    properties: const [
      PropertyDefinition(
        name: 'turns',
        type: PropertyType.slider,
        defaultValue: 0.0,
        min: 0.0,
        max: 4.0,
      ),
    ],
    previewBuilder: (props) {
      // Mocking the explicit animation using TweenAnimationBuilder
      return Container(
        height: 200,
        alignment: Alignment.center,
        color: Colors.grey.shade900,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: props['turns']),
          duration: const Duration(milliseconds: 500),
          builder: (context, value, child) {
            return Transform.rotate(angle: value * 2 * 3.14159, child: child);
          },
          child: const Icon(Icons.refresh, size: 50, color: Colors.blue),
        ),
      );
    },
    codeBuilder: (props) {
      return '''RotationTransition(
  turns: _animationController, // Mocked in preview
  child: Icon(Icons.refresh, size: 50, color: Colors.blue),
)''';
    },
  ),
};
