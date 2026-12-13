import 'package:flutter/widgets.dart';

import '../models/learning/widget_lesson.dart';

class AccessibilityFinding {
  final String title;
  final String detail;
  final bool passed;

  const AccessibilityFinding({
    required this.title,
    required this.detail,
    required this.passed,
  });
}

/// Deterministic configuration checks complement, but do not replace, semantic
/// tree audits and testing with real assistive technologies.
class AccessibilityAuditService {
  const AccessibilityAuditService();

  List<AccessibilityFinding> audit(
    WidgetLesson lesson,
    Map<String, dynamic> properties, {
    double textScale = 1,
  }) {
    return lesson.accessibilityRules
        .map((rule) {
          switch (rule.type) {
            case AccessibilityRuleType.colorContrast:
              final foreground = properties[rule.foregroundProperty];
              final background = properties[rule.backgroundProperty];
              if (foreground is! Color || background is! Color) {
                return AccessibilityFinding(
                  title: rule.title,
                  detail:
                      'Colors unavailable; check contrast in the rendered widget.',
                  passed: false,
                );
              }
              final contrast = contrastRatio(foreground, background);
              return AccessibilityFinding(
                title: rule.title,
                detail:
                    '${contrast.toStringAsFixed(2)}:1 contrast; ${rule.minimumContrast}:1 required.',
                passed: contrast >= rule.minimumContrast,
              );
            case AccessibilityRuleType.textScale:
              return AccessibilityFinding(
                title: rule.title,
                detail:
                    'Preview and test at ${textScale.toStringAsFixed(1)}× text scale.',
                passed: textScale <= 2,
              );
            case AccessibilityRuleType.minimumTouchTarget:
              return AccessibilityFinding(
                title: rule.title,
                detail:
                    'Verify a minimum ${rule.minimumSize.toInt()}×${rule.minimumSize.toInt()} logical-pixel target.',
                passed: true,
              );
            case AccessibilityRuleType.semantics:
              return AccessibilityFinding(
                title: rule.title,
                detail: rule.description,
                passed: true,
              );
          }
        })
        .toList(growable: false);
  }

  static double contrastRatio(Color a, Color b) {
    final first = a.computeLuminance();
    final second = b.computeLuminance();
    final lighter = first > second ? first : second;
    final darker = first > second ? second : first;
    return (lighter + 0.05) / (darker + 0.05);
  }
}
