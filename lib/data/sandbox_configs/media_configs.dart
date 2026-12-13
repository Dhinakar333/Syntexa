import 'package:flutter/material.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';

final Map<String, WidgetSandboxConfig> mediaConfigs = {
  'Image': WidgetSandboxConfig(
    widgetName: 'Image',
    properties: const [
      PropertyDefinition(
        name: 'width',
        type: PropertyType.slider,
        defaultValue: 150.0,
        min: 50.0,
        max: 300.0,
      ),
      PropertyDefinition(
        name: 'height',
        type: PropertyType.slider,
        defaultValue: 150.0,
        min: 50.0,
        max: 300.0,
      ),
      PropertyDefinition(
        name: 'fit',
        type: PropertyType.dropdown,
        defaultValue: 'cover',
        options: ['cover', 'contain', 'fill', 'fitWidth', 'fitHeight'],
      ),
    ],
    previewBuilder: (props) {
      BoxFit fit = BoxFit.cover;
      switch (props['fit']) {
        case 'contain':
          fit = BoxFit.contain;
          break;
        case 'fill':
          fit = BoxFit.fill;
          break;
        case 'fitWidth':
          fit = BoxFit.fitWidth;
          break;
        case 'fitHeight':
          fit = BoxFit.fitHeight;
          break;
      }
      return Container(
        color: Colors.grey.shade900,
        child: Image.network(
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          width: props['width'],
          height: props['height'],
          fit: fit,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 50),
        ),
      );
    },
    codeBuilder: (props) {
      return '''Image.network(
  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
  width: ${props['width']},
  height: ${props['height']},
  fit: BoxFit.${props['fit']},
)''';
    },
  ),
  'FadeInImage': WidgetSandboxConfig(
    widgetName: 'FadeInImage',
    properties: const [
      PropertyDefinition(
        name: 'width',
        type: PropertyType.slider,
        defaultValue: 200.0,
        min: 50.0,
        max: 300.0,
      ),
      PropertyDefinition(
        name: 'height',
        type: PropertyType.slider,
        defaultValue: 200.0,
        min: 50.0,
        max: 300.0,
      ),
      PropertyDefinition(
        name: 'fadeInDuration',
        type: PropertyType.slider,
        defaultValue: 1.0,
        min: 0.1,
        max: 5.0,
      ),
    ],
    previewBuilder: (props) {
      return Container(
        color: Colors.grey.shade900,
        child: FadeInImage.assetNetwork(
          placeholder: 'assets/syntexalogo.png', // Fallback to app logo
          image:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          width: props['width'],
          height: props['height'],
          fadeInDuration: Duration(
            milliseconds: (props['fadeInDuration'] * 1000).toInt(),
          ),
          imageErrorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 50),
        ),
      );
    },
    codeBuilder: (props) {
      return '''FadeInImage.assetNetwork(
  placeholder: 'assets/placeholder.png',
  image: 'https://example.com/image.jpg',
  width: ${props['width']},
  height: ${props['height']},
  fadeInDuration: Duration(milliseconds: ${(props['fadeInDuration'] * 1000).toInt()}),
)''';
    },
  ),
};
