import 'package:flutter/foundation.dart';

import '../models/learning/widget_lesson.dart';

class ExerciseResult {
  final bool complete;
  final List<String> remainingProperties;

  const ExerciseResult({
    required this.complete,
    required this.remainingProperties,
  });
}

class ExerciseService {
  const ExerciseService();

  ExerciseResult evaluate(Exercise exercise, Map<String, dynamic> properties) {
    final remaining = <String>[];
    for (final expected in exercise.expectedProperties.entries) {
      if (!_matches(properties[expected.key], expected.value)) {
        remaining.add(expected.key);
      }
    }
    return ExerciseResult(
      complete: remaining.isEmpty,
      remainingProperties: List.unmodifiable(remaining),
    );
  }

  bool _matches(dynamic actual, dynamic expected) {
    if (actual is num && expected is num) {
      return (actual.toDouble() - expected.toDouble()).abs() < 0.0001;
    }
    if (actual is String && expected is String) {
      return actual.trim().toLowerCase() == expected.trim().toLowerCase();
    }
    return actual == expected ||
        mapEquals(
          actual is Map ? actual : null,
          expected is Map ? expected : null,
        );
  }
}
