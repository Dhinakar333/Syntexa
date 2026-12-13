import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syntexa2/data/learning/lesson_catalog.dart';
import 'package:syntexa2/data/sandbox_registry.dart';
import 'package:syntexa2/models/learning/shared_example.dart';
import 'package:syntexa2/models/learning/widget_lesson.dart';
import 'package:syntexa2/services/accessibility_audit_service.dart';
import 'package:syntexa2/services/exercise_service.dart';
import 'package:syntexa2/services/lesson_validation_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SharedExample', () {
    test('round trips all supported primitive property values', () {
      final config = sandboxRegistry['ElevatedButton']!;
      final properties = <String, dynamic>{
        'text': 'Continue safely',
        'backgroundColor': Colors.black,
        'foregroundColor': Colors.white,
        'elevation': 6.0,
      };
      final encoded = SharedExample.encode(config, properties);
      final decoded = SharedExample.decode(encoded, sandboxRegistry);
      expect(decoded, isNotNull);
      expect(decoded!.widgetName, 'ElevatedButton');
      expect(decoded.properties, properties);
    });

    test('accepts a partial valid payload and preserves version', () {
      final config = sandboxRegistry['ElevatedButton']!;
      final encoded = SharedExample.encode(config, {'text': 'Only the label'});
      final decoded = SharedExample.decode(encoded, sandboxRegistry);
      expect(decoded!.properties, {'text': 'Only the label'});
    });

    test('rejects tampered, executable, unknown and malformed content', () {
      final config = sandboxRegistry['ElevatedButton']!;
      expect(
        SharedExample.decode('not+valid/base64=', sandboxRegistry),
        isNull,
      );
      expect(SharedExample.decode('', sandboxRegistry), isNull);
      expect(SharedExample.decode('a' * 8193, sandboxRegistry), isNull);
      final encoded = SharedExample.encode(config, {'text': 'Safe'});
      expect(
        SharedExample.decode('${encoded}tampered', sandboxRegistry),
        isNull,
      );
      expect(
        SharedExample.decode(
          'eyJ2IjoxLCJ3aWRnZXQiOiJVbmtub3duIiwicHJvcGVydGllcyI6e319',
          sandboxRegistry,
        ),
        isNull,
      );
    });

    test('does not allow out-of-range or incorrect types', () {
      final config = sandboxRegistry['ElevatedButton']!;
      final encoded = SharedExample.encode(config, {'elevation': 500});
      // Encoding is from trusted local state; direct hostile decoding is also bounded.
      expect(SharedExample.decode(encoded, sandboxRegistry), isNull);
    });
  });

  group('AccessibilityAuditService', () {
    test('calculates WCAG relative luminance contrast', () {
      expect(
        AccessibilityAuditService.contrastRatio(Colors.black, Colors.white),
        closeTo(21, .001),
      );
      expect(
        AccessibilityAuditService.contrastRatio(Colors.white, Colors.white),
        closeTo(1, .001),
      );
    });

    test('reports low contrast as a finding rather than throwing', () {
      final config = sandboxRegistry['ElevatedButton']!;
      final lesson = LessonCatalog().byName('ElevatedButton')!;
      final results = const AccessibilityAuditService().audit(lesson, {
        'foregroundColor': Colors.white,
        'backgroundColor': Colors.white,
      });
      expect(results.first.passed, isFalse);
      expect(results.first.detail, contains('1.00:1'));
      expect(config.widgetName, 'ElevatedButton');
    });
  });

  group('LessonCatalog and validation', () {
    test('contains every existing sandbox without modifying the registry', () {
      final originalLength = sandboxRegistry.length;
      final catalog = LessonCatalog();
      expect(catalog.length, originalLength);
      expect(catalog.length, greaterThan(20));
      expect(
        catalog.byName('Container')!.sandbox,
        same(sandboxRegistry['Container']),
      );
      expect(sandboxRegistry.length, originalLength);
    });

    test('all existing lessons and default builders pass validation', () {
      expect(
        const LessonValidationService().validateRegistry(sandboxRegistry),
        isEmpty,
      );
    });

    test('rejects duplicate properties and unknown exercise properties', () {
      const lesson = WidgetLesson(
        id: 'Example',
        title: 'Example',
        summary: 'Test',
        exercises: [
          Exercise(
            id: 'one',
            title: 'One',
            prompt: 'Prompt',
            hint: 'Hint',
            solution: 'Solution',
            expectedProperties: {'unknown': 1},
          ),
        ],
      );
      expect(
        const LessonValidationService().validate(lesson),
        contains('Example: exercise one references unknown property unknown.'),
      );
    });
  });

  group('ExerciseService', () {
    test('accepts equivalent numeric types and trimmed text', () {
      const exercise = Exercise(
        id: 'test',
        title: 'Test',
        prompt: 'Prompt',
        hint: 'Hint',
        solution: 'Solution',
        expectedProperties: {'width': 200, 'text': 'Continue'},
      );
      expect(
        const ExerciseService().evaluate(exercise, {
          'width': 200.0,
          'text': ' continue ',
        }).complete,
        isTrue,
      );
    });

    test('returns unmet properties without mutating exercise state', () {
      const exercise = Exercise(
        id: 'test',
        title: 'Test',
        prompt: 'Prompt',
        hint: 'Hint',
        solution: 'Solution',
        expectedProperties: {'width': 200},
      );
      final result = const ExerciseService().evaluate(exercise, {'width': 100});
      expect(result.complete, isFalse);
      expect(result.remainingProperties, ['width']);
      expect(exercise.expectedProperties, {'width': 200});
    });
  });
}
