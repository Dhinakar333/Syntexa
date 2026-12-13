import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/responsive/responsive_layout.dart';
import '../data/widget_repository.dart';
import 'common/hover_builder.dart';

class TheoryCard extends StatelessWidget {
  final String widgetName;

  const TheoryCard({super.key, required this.widgetName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isWebOrDesktop = ResponsiveHelper.isWebOrDesktop(context);

    final data = WidgetRepository().getWidgetData(widgetName);
    final descriptionResult =
        data?['description'] ?? 'No description available.';
    final syntaxResult = data?['syntax'] ?? 'Widget not found in Database';

    final horizontalPadding = isWebOrDesktop ? 48.0 : 16.0;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Widget Header Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark
                      ? theme.colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.3,
                        )
                      : theme.colorScheme.primaryContainer.withValues(
                          alpha: 0.2,
                        ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: 22,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Overview",
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      descriptionResult,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.5,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Syntax Section Header & Copy Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.code_rounded,
                        size: 22,
                        color: theme.colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Code Syntax",
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  HoverIconButton(
                    icon: Icons.copy_rounded,
                    tooltip: "Copy Syntax",
                    size: 18,
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: syntaxResult));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$widgetName syntax copied to clipboard!',
                          ),
                          duration: const Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Code Syntax Box
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E1E1E)
                      : const Color(
                          0xFF2B2B2B,
                        ), // High contrast dark editor style
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark ? Colors.white12 : Colors.black26,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(18),
                child: SelectableText(
                  syntaxResult,
                  style: const TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 14.5,
                    height: 1.45,
                    color: Color(0xFFE6E6E6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
