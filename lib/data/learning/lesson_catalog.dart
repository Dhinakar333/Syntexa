import '../../models/learning/widget_lesson.dart';
import '../../models/widget_sandbox_config.dart';
import '../sandbox_registry.dart';
import 'exercise_definitions.dart';

/// Existing sandboxes remain the source of truth. Optional lesson content is
/// merged here, keeping catalog expansion separate from screens and BLoCs.
class LessonCatalog {
  final Map<String, WidgetSandboxConfig> sandboxes;
  late final Map<String, WidgetLesson> _lessons;

  LessonCatalog({Map<String, WidgetSandboxConfig>? sandboxes})
    : sandboxes = sandboxes ?? sandboxRegistry {
    _lessons = {
      for (final entry in this.sandboxes.entries)
        entry.key: _buildLesson(entry.key, entry.value),
    };
  }

  List<WidgetLesson> get lessons => List.unmodifiable(_lessons.values);
  List<String> get widgetNames => List.unmodifiable(_lessons.keys);
  int get length => _lessons.length;
  bool contains(String widgetName) => _lessons.containsKey(widgetName);
  WidgetLesson? byName(String widgetName) => _lessons[widgetName];
  WidgetLesson? byId(String id) => _lessons[id];

  WidgetLesson _buildLesson(String name, WidgetSandboxConfig sandbox) {
    final base = WidgetLesson.fromSandbox(sandbox);
    final exercises = exerciseDefinitions[name] ?? const <Exercise>[];
    final hasBackground = sandbox.properties.any(
      (property) => property.name == 'backgroundColor',
    );
    final hasForeground = sandbox.properties.any(
      (property) => property.name == 'foregroundColor',
    );
    final accessibilityRules = name.toLowerCase().contains('button')
        ? [
            if (hasBackground && hasForeground)
              const AccessibilityRule(
                id: 'contrast',
                title: 'Text and icon contrast',
                description:
                    'Foreground and background should meet WCAG AA contrast.',
                type: AccessibilityRuleType.colorContrast,
              ),
            const AccessibilityRule(
              id: 'touch-target',
              title: 'Touch target',
              description:
                  'Interactive targets should be at least 48×48 logical pixels.',
              type: AccessibilityRuleType.minimumTouchTarget,
            ),
          ]
        : const <AccessibilityRule>[];
    return WidgetLesson(
      id: base.id,
      title: base.title,
      summary: base.summary,
      properties: base.properties,
      examples: base.examples,
      exercises: exercises,
      accessibilityRules: accessibilityRules,
      sandbox: sandbox,
    );
  }
}
