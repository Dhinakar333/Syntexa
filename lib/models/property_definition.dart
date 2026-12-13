enum PropertyType { slider, colorPicker, dropdown, textInput, toggle }

class PropertyDefinition {
  final String name;
  final PropertyType type;
  final dynamic defaultValue;
  final double? min;
  final double? max;
  final List<String>? options;

  const PropertyDefinition({
    required this.name,
    required this.type,
    required this.defaultValue,
    this.min,
    this.max,
    this.options,
  });
}
