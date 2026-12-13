import '../models/learning/widget_lesson.dart';
import '../models/widget_sandbox_config.dart';

class LessonValidationService {
  const LessonValidationService();

  List<String> validate(WidgetLesson lesson) {
    final errors = <String>[];
    if (lesson.id.trim().isEmpty) errors.add('Lesson ID cannot be empty.');
    if (lesson.title.trim().isEmpty) {
      errors.add('${lesson.id}: title cannot be empty.');
    }
    if (lesson.summary.trim().isEmpty) {
      errors.add('${lesson.id}: summary cannot be empty.');
    }
    errors.addAll(
      _uniqueIds(lesson.id, 'property', lesson.properties.map((p) => p.name)),
    );
    errors.addAll(
      _uniqueIds(lesson.id, 'example', lesson.examples.map((e) => e.id)),
    );
    errors.addAll(
      _uniqueIds(lesson.id, 'exercise', lesson.exercises.map((e) => e.id)),
    );
    for (final example in lesson.examples) {
      if (example.code.trim().isEmpty) {
        errors.add('${lesson.id}: example ${example.id} has no code.');
      }
    }
    for (final exercise in lesson.exercises) {
      if (exercise.prompt.trim().isEmpty || exercise.solution.trim().isEmpty) {
        errors.add(
          '${lesson.id}: exercise ${exercise.id} needs a prompt and solution.',
        );
      }
      for (final name in exercise.expectedProperties.keys) {
        if (lesson.properties.every((property) => property.name != name)) {
          errors.add(
            '${lesson.id}: exercise ${exercise.id} references unknown property $name.',
          );
        }
      }
    }
    return List.unmodifiable(errors);
  }

  List<String> validateRegistry(Map<String, WidgetSandboxConfig> registry) {
    final errors = <String>[];
    for (final entry in registry.entries) {
      if (entry.key != entry.value.widgetName) {
        errors.add(
          'Registry key ${entry.key} does not match ${entry.value.widgetName}.',
        );
      }
      errors.addAll(validate(WidgetLesson.fromSandbox(entry.value)));
      try {
        final properties = {
          for (final p in entry.value.properties) p.name: p.defaultValue,
        };
        entry.value.previewBuilder(properties);
        if (entry.value.codeBuilder(properties).trim().isEmpty) {
          errors.add('${entry.key}: generated code is empty.');
        }
      } catch (error) {
        errors.add('${entry.key}: default configuration failed: $error');
      }
    }
    return List.unmodifiable(errors);
  }

  Iterable<String> _uniqueIds(
    String lesson,
    String type,
    Iterable<String> ids,
  ) sync* {
    final seen = <String>{};
    for (final id in ids) {
      if (id.trim().isEmpty) yield '$lesson: $type ID cannot be empty.';
      if (!seen.add(id)) yield '$lesson: duplicate $type ID $id.';
    }
  }
}
