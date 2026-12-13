import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/darcula.dart';
import 'package:flutter/services.dart';

import '../blocs/sandbox/sandbox_bloc.dart';
import '../blocs/sandbox/sandbox_event.dart';
import '../blocs/sandbox/sandbox_state.dart';
import '../core/responsive/responsive_layout.dart';
import '../models/property_definition.dart';
import '../models/widget_sandbox_config.dart';
import '../data/sandbox_registry.dart';
import '../data/learning/lesson_catalog.dart';
import '../services/example_sharing_service.dart';
import 'learning/snippet_editor_sheet.dart';

import 'controls/material_color_picker.dart';
import 'controls/slider_control.dart';
import 'controls/dropdown_control.dart';
import 'controls/text_input_control.dart';
import 'controls/toggle_control.dart';
import 'common/hover_builder.dart';

class PracticalPlayground extends StatelessWidget {
  final String widgetName;

  const PracticalPlayground({
    super.key,
    required this.widgetName,
    this.sharedExamplePayload,
    this.sharingService = const ExampleSharingService(),
  });

  /// Optional deep-link payload. Invalid payloads are safely ignored here and
  /// reported in the workspace without blocking the existing playground.
  final String? sharedExamplePayload;
  final ExampleSharingService sharingService;

  @override
  Widget build(BuildContext context) {
    final config = sandboxRegistry[widgetName];
    if (config == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.construction_rounded,
                size: 48,
                color: Theme.of(context).colorScheme.outline,
              ),
              const SizedBox(height: 12),
              Text(
                'Interactive sandbox coming soon for $widgetName!',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Switch to Theory mode to view full syntax and documentation.',
                style: TextStyle(fontSize: 13, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return BlocBuilder<SandboxBloc, SandboxState>(
      builder: (context, state) {
        if (state.widgetName != widgetName) {
          return const Center(child: CircularProgressIndicator());
        }

        final isWide = ResponsiveHelper.width(context) > 850;

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Controls panel on the left
              SizedBox(
                width: 320,
                child: _buildControlsPanel(
                  config,
                  state,
                  context,
                  isWide: true,
                ),
              ),
              const VerticalDivider(width: 1, thickness: 1),
              // Preview & Code on the right
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      flex: 6,
                      child: _buildPreviewPanel(config, state, context),
                    ),
                    const Divider(height: 1, thickness: 1),
                    Expanded(
                      flex: 4,
                      child: _buildCodePanel(context, state, isWide: true),
                    ),
                  ],
                ),
              ),
            ],
          );
        }

        // Mobile layout: vertical scrollable stack with bounded children
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 280,
                child: _buildPreviewPanel(config, state, context),
              ),
              const Divider(height: 1, thickness: 1),
              _buildControlsPanel(config, state, context, isWide: false),
              const Divider(height: 1, thickness: 1),
              _buildCodePanel(context, state, isWide: false),
            ],
          ),
        );
      },
    );
  }

  Widget _buildControlsPanel(
    WidgetSandboxConfig config,
    SandboxState state,
    BuildContext context, {
    required bool isWide,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final header = Row(
      children: [
        Icon(Icons.tune_rounded, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          'Properties',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );

    if (isWide) {
      return Container(
        color: isDark
            ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
            : theme.colorScheme.surfaceContainerLowest,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header,
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                physics: const ClampingScrollPhysics(),
                itemCount: config.properties.length,
                itemBuilder: (context, index) =>
                    _buildPropertyControl(config.properties[index], state),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile layout: render controls directly without Expanded
    return Container(
      width: double.infinity,
      color: isDark
          ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
          : theme.colorScheme.surfaceContainerLowest,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          header,
          const SizedBox(height: 12),
          ...config.properties.map(
            (prop) => _buildPropertyControl(prop, state),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyControl(PropertyDefinition prop, SandboxState state) {
    final currentValue = state.currentProperties[prop.name];

    switch (prop.type) {
      case PropertyType.slider:
        return SliderControl(
          propertyName: prop.name,
          currentValue: (currentValue as num?)?.toDouble() ?? 0.0,
          min: prop.min ?? 0,
          max: prop.max ?? 100,
        );
      case PropertyType.colorPicker:
        return MaterialColorPicker(
          propertyName: prop.name,
          currentValue: currentValue is Color ? currentValue : Colors.blue,
        );
      case PropertyType.dropdown:
        return DropdownControl(
          propertyName: prop.name,
          currentValue: currentValue?.toString() ?? '',
          options: prop.options ?? [],
        );
      case PropertyType.textInput:
        return CustomTextInputControl(
          propertyName: prop.name,
          currentValue: currentValue?.toString() ?? '',
        );
      case PropertyType.toggle:
        return ToggleControl(
          propertyName: prop.name,
          currentValue: currentValue is bool ? currentValue : false,
        );
    }
  }

  Widget _buildPreviewPanel(
    WidgetSandboxConfig config,
    SandboxState state,
    BuildContext context,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      color: isDark ? const Color(0xFF141414) : const Color(0xFFFBFBFB),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: config.previewBuilder(state.currentProperties),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: HoverIconButton(
              icon: Icons.refresh_rounded,
              tooltip: "Reset Sandbox Defaults",
              onPressed: () {
                context.read<SandboxBloc>().add(ResetSandbox());
              },
            ),
          ),
          Positioned(
            top: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: theme.dividerColor.withValues(alpha: 0.3),
                ),
              ),
              child: const Text(
                'LIVE PREVIEW',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodePanel(
    BuildContext context,
    SandboxState state, {
    required bool isWide,
  }) {
    final workspaceAction = IconButton(
      icon: const Icon(Icons.open_in_new_rounded, size: 20),
      tooltip: 'Open editable snippet, exercises, and accessibility tools',
      color: Colors.white70,
      onPressed: () => _openWorkspace(context, state),
    );
    if (isWide) {
      return Container(
        width: double.infinity,
        color: const Color(0xFF1E1E1E),
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: HighlightView(
                  state.generatedCode,
                  language: 'dart',
                  theme: darculaTheme,
                  padding: const EdgeInsets.fromLTRB(10, 48, 48, 10),
                  textStyle: const TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ),
            ),
            Positioned(top: 0, right: 40, child: workspaceAction),
            Positioned(
              top: 4,
              right: 4,
              child: HoverIconButton(
                icon: Icons.copy_rounded,
                tooltip: "Copy Dart Code",
                color: Colors.white70,
                size: 20,
                onPressed: () => _copyCode(context, state.generatedCode),
              ),
            ),
            const Positioned(
              top: 8,
              left: 10,
              child: Text(
                'GENERATED CODE',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.bold,
                  color: Colors.white38,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile layout: Column with header and horizontally scrollable code
    return Container(
      width: double.infinity,
      color: const Color(0xFF1E1E1E),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'GENERATED CODE',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.bold,
                  color: Colors.white38,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  workspaceAction,
                  HoverIconButton(
                    icon: Icons.copy_rounded,
                    tooltip: "Copy Dart Code",
                    color: Colors.white70,
                    size: 20,
                    onPressed: () => _copyCode(context, state.generatedCode),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: HighlightView(
              state.generatedCode,
              language: 'dart',
              theme: darculaTheme,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              textStyle: const TextStyle(
                fontFamily: 'Courier',
                fontSize: 13.0,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openWorkspace(BuildContext context, SandboxState state) {
    final lesson = LessonCatalog().byName(widgetName);
    final config = sandboxRegistry[widgetName];
    if (lesson == null || config == null) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => SnippetEditorSheet(
        lesson: lesson,
        initialProperties: state.currentProperties,
        initialPayload: sharedExamplePayload,
        sharingService: sharingService,
        onApply: (name, properties) => context.read<SandboxBloc>().add(
          ImportSandboxProperties(name, properties),
        ),
      ),
    );
  }

  void _copyCode(BuildContext context, String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sandbox code copied to clipboard!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
