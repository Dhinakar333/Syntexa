import '../widgets.dart';

class WidgetRepository {
  static final WidgetRepository _instance = WidgetRepository._internal();
  factory WidgetRepository() => _instance;
  WidgetRepository._internal() {
    _init();
  }

  late final List<String> allWidgetNames;
  final Map<String, Map<String, String>> _widgetData = {};

  void _init() {
    allWidgetNames = [];
    for (var category in groupedWidgets.values) {
      for (var entry in category.entries) {
        allWidgetNames.add(entry.key);
        _widgetData[entry.key.toLowerCase().trim()] = entry.value;
      }
    }
  }

  Map<String, String>? getWidgetData(String name) {
    return _widgetData[name.toLowerCase().trim()];
  }
}
