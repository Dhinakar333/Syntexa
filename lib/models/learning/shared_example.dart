import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../property_definition.dart';
import '../widget_sandbox_config.dart';

/// Versioned, bounded payload. It contains only primitive property values;
/// executable source code and arbitrary serialized objects are never accepted.
class SharedExample {
  static const int version = 1;
  static const int maxPayloadLength = 8192;
  static const int maxProperties = 40;

  final String widgetName;
  final Map<String, dynamic> properties;

  const SharedExample({required this.widgetName, required this.properties});

  static String encode(
    WidgetSandboxConfig config,
    Map<String, dynamic> values,
  ) {
    final payload = <String, Object?>{
      'v': version,
      'widget': config.widgetName,
      'properties': <String, Object?>{
        for (final property in config.properties)
          if (values.containsKey(property.name))
            property.name: _encodeValue(values[property.name], property),
      },
    };
    return base64Url
        .encode(utf8.encode(jsonEncode(payload)))
        .replaceAll('=', '');
  }

  static SharedExample? decode(
    String payload,
    Map<String, WidgetSandboxConfig> registry,
  ) {
    try {
      if (payload.isEmpty ||
          payload.length > maxPayloadLength ||
          !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(payload)) {
        return null;
      }
      final padded = payload.padRight(
        payload.length + (4 - payload.length % 4) % 4,
        '=',
      );
      final json = jsonDecode(utf8.decode(base64Url.decode(padded)));
      if (json is! Map<String, dynamic> ||
          json['v'] != version ||
          json['widget'] is! String ||
          json['properties'] is! Map) {
        return null;
      }
      final config = registry[json['widget']];
      if (config == null) return null;
      final encodedProperties = json['properties'] as Map;
      if (encodedProperties.length > maxProperties) return null;
      final properties = <String, dynamic>{};
      for (final definition in config.properties) {
        if (!encodedProperties.containsKey(definition.name)) continue;
        final value = _decodeValue(
          encodedProperties[definition.name],
          definition,
        );
        if (value == null) return null;
        properties[definition.name] = value;
      }
      return SharedExample(
        widgetName: config.widgetName,
        properties: properties,
      );
    } on FormatException {
      return null;
    } on ArgumentError {
      return null;
    } on TypeError {
      return null;
    }
  }

  static Object? _encodeValue(dynamic value, PropertyDefinition property) {
    switch (property.type) {
      case PropertyType.colorPicker:
        return value is Color ? value.toARGB32() : null;
      case PropertyType.slider:
        return value is num ? value.toDouble() : null;
      case PropertyType.toggle:
        return value is bool ? value : null;
      case PropertyType.textInput:
      case PropertyType.dropdown:
        return value?.toString();
    }
  }

  static dynamic _decodeValue(dynamic value, PropertyDefinition property) {
    switch (property.type) {
      case PropertyType.colorPicker:
        return value is int && value >= 0 && value <= 0xffffffff
            ? Color(value)
            : null;
      case PropertyType.slider:
        return value is num &&
                value.isFinite &&
                value >= (property.min ?? 0) &&
                value <= (property.max ?? 100)
            ? value.toDouble()
            : null;
      case PropertyType.toggle:
        return value is bool ? value : null;
      case PropertyType.textInput:
        return value is String && value.length <= 500 ? value : null;
      case PropertyType.dropdown:
        return value is String && (property.options?.contains(value) ?? false)
            ? value
            : null;
    }
  }
}
