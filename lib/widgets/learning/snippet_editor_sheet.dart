import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/learning/widget_lesson.dart';
import '../../models/property_definition.dart';
import '../../models/widget_sandbox_config.dart';
import '../../services/accessibility_audit_service.dart';
import '../../services/example_sharing_service.dart';
import '../../services/exercise_service.dart';

/// A modal workspace keeps the existing playground UI untouched. It edits the
/// same validated property model as the playground, never executable Dart.
class SnippetEditorSheet extends StatefulWidget {
  final WidgetLesson lesson;
  final Map<String, dynamic> initialProperties;
  final void Function(String widgetName, Map<String, dynamic> properties)
  onApply;
  final ExampleSharingService sharingService;
  final String? initialPayload;

  const SnippetEditorSheet({
    super.key,
    required this.lesson,
    required this.initialProperties,
    required this.onApply,
    this.sharingService = const ExampleSharingService(),
    this.initialPayload,
  });

  @override
  State<SnippetEditorSheet> createState() => _SnippetEditorSheetState();
}

class _SnippetEditorSheetState extends State<SnippetEditorSheet> {
  late Map<String, dynamic> _properties;
  int _tab = 0;
  int _exampleIndex = 0;
  int _exerciseIndex = 0;
  String? _importError;
  bool _showHint = false;
  bool _showSolution = false;
  bool _isAuditing = false;

  void _restoreInitialPayload() {
    final payload = widget.initialPayload;
    if (payload == null) return;
    final shared = widget.sharingService.restorePayload(payload);
    if (shared == null || shared.widgetName != _config.widgetName) {
      _importError =
          'This share link is invalid or belongs to another widget. Your current example was not changed.';
      return;
    }
    _properties = Map.unmodifiable({
      ...widget.initialProperties,
      ...shared.properties,
    });
  }

  void _showImportDialog() {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Import shared example'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Share link or payload',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final raw = controller.text.trim();
              final payload =
                  Uri.tryParse(raw)?.queryParameters['example'] ?? raw;
              final shared = payload.isEmpty
                  ? null
                  : widget.sharingService.restorePayload(payload);
              if (shared == null || shared.widgetName != _config.widgetName) {
                setState(
                  () => _importError =
                      'Invalid example. Check the link and widget, then try again.',
                );
              } else {
                setState(() {
                  _properties = Map.unmodifiable({
                    ..._properties,
                    ...shared.properties,
                  });
                  _importError = null;
                });
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Import'),
          ),
        ],
      ),
    ).whenComplete(controller.dispose);
  }

  WidgetSandboxConfig get _config => widget.lesson.sandbox!;

  @override
  void initState() {
    super.initState();
    _properties = Map.unmodifiable(widget.initialProperties);
    _restoreInitialPayload();
  }

  void _setProperty(String name, dynamic value) {
    setState(() {
      _properties = Map.unmodifiable({..._properties, name: value});
    });
  }

  String get _generatedCode => _config.codeBuilder(_properties);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.92,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.lesson.title} workspace',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Safe property editing · live generated Dart',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close workspace',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(
                    value: 0,
                    icon: Icon(Icons.edit_outlined),
                    label: Text('Snippet'),
                  ),
                  ButtonSegment(
                    value: 1,
                    icon: Icon(Icons.school_outlined),
                    label: Text('Exercises'),
                  ),
                  ButtonSegment(
                    value: 2,
                    icon: Icon(Icons.accessibility_new),
                    label: Text('Accessibility'),
                  ),
                ],
                selected: {_tab},
                onSelectionChanged: (selection) =>
                    setState(() => _tab = selection.first),
              ),
            ),
            const Divider(height: 20),
            Expanded(
              child: IndexedStack(
                index: _tab,
                children: [
                  _buildSnippetTab(),
                  _buildExercisesTab(),
                  _buildAccessibilityTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSnippetTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        if (_importError != null)
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: ListTile(
              leading: const Icon(Icons.error_outline),
              title: Text(_importError!),
              trailing: IconButton(
                onPressed: () => setState(() => _importError = null),
                icon: const Icon(Icons.close),
              ),
            ),
          ),
        if (widget.lesson.examples.length > 1) ...[
          DropdownButtonFormField<int>(
            // ignore: deprecated_member_use
            value: _exampleIndex,
            decoration: const InputDecoration(
              labelText: 'Example',
              border: OutlineInputBorder(),
            ),
            items: [
              for (
                var index = 0;
                index < widget.lesson.examples.length;
                index++
              )
                DropdownMenuItem(
                  value: index,
                  child: Text(widget.lesson.examples[index].title),
                ),
            ],
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _exampleIndex = value;
                _properties = Map.unmodifiable({
                  for (final property in _config.properties)
                    property.name: property.defaultValue,
                });
              });
            },
          ),
          const SizedBox(height: 16),
        ],
        Text('Edit properties', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        const Text(
          'Changes update the Dart below. Apply them to synchronize the original playground.',
        ),
        const SizedBox(height: 12),
        ..._config.properties.map(_buildEditor),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                'Generated Dart',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton(
              tooltip: 'Copy generated Dart',
              onPressed: () => _copy(_generatedCode, 'Dart code copied.'),
              icon: const Icon(Icons.copy_outlined),
            ),
            IconButton(
              tooltip: 'Copy shareable example',
              onPressed: _share,
              icon: const Icon(Icons.share_outlined),
            ),
          ],
        ),
        Container(
          constraints: const BoxConstraints(minHeight: 180),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xff1e1e1e),
            borderRadius: BorderRadius.circular(10),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SelectableText(
              _generatedCode,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                height: 1.5,
                color: Color(0xffe6e6e6),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _showImportDialog,
              icon: const Icon(Icons.link),
              label: const Text('Import'),
            ),
            OutlinedButton.icon(
              onPressed: () => setState(
                () => _properties = Map.unmodifiable({
                  for (final property in _config.properties)
                    property.name: property.defaultValue,
                }),
              ),
              icon: const Icon(Icons.restart_alt),
              label: const Text('Reset'),
            ),
            FilledButton.icon(
              onPressed: () {
                widget.onApply(_config.widgetName, _properties);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.check),
              label: const Text('Apply to playground'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEditor(PropertyDefinition property) {
    final value = _properties[property.name];
    final label = property.name[0].toUpperCase() + property.name.substring(1);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: switch (property.type) {
        PropertyType.textInput => TextFormField(
          key: ValueKey('${property.name}-$value'),
          initialValue: value?.toString() ?? '',
          maxLength: 500,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
          onChanged: (text) => _setProperty(property.name, text),
        ),
        PropertyType.toggle => SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label),
          value: value is bool ? value : false,
          onChanged: (enabled) => _setProperty(property.name, enabled),
        ),
        PropertyType.slider => Column(
          children: [
            Row(
              children: [
                Expanded(child: Text(label)),
                Text(value?.toStringAsFixed(1) ?? '0'),
              ],
            ),
            Slider(
              value: ((value as num?)?.toDouble() ?? property.min ?? 0).clamp(
                property.min ?? 0,
                property.max ?? 100,
              ),
              min: property.min ?? 0,
              max: property.max ?? 100,
              onChanged: (number) => _setProperty(property.name, number),
            ),
          ],
        ),
        PropertyType.dropdown => DropdownButtonFormField<String>(
          // ignore: deprecated_member_use
          value: property.options?.contains(value?.toString()) == true
              ? value.toString()
              : property.options?.firstOrNull,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
          items: [
            for (final option in property.options ?? const <String>[])
              DropdownMenuItem(value: option, child: Text(option)),
          ],
          onChanged: (option) => _setProperty(property.name, option),
        ),
        PropertyType.colorPicker => InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
          child: DropdownButton<int>(
            isExpanded: true,
            underline: const SizedBox.shrink(),
            value: value is Color ? value.toARGB32() : null,
            items: [
              for (final color in const [
                Colors.blue,
                Colors.white,
                Colors.black,
                Colors.red,
                Colors.green,
                Colors.orange,
                Colors.purple,
                Colors.grey,
              ])
                DropdownMenuItem(
                  value: color.toARGB32(),
                  child: Row(
                    children: [
                      CircleAvatar(radius: 9, backgroundColor: color),
                      const SizedBox(width: 10),
                      Text(_colorName(color)),
                    ],
                  ),
                ),
            ],
            onChanged: (color) {
              if (color != null) _setProperty(property.name, Color(color));
            },
          ),
        ),
      },
    );
  }

  String _colorName(Color color) {
    if (color == Colors.blue) return 'Blue';
    if (color == Colors.red) return 'Red';
    if (color == Colors.green) return 'Green';
    if (color == Colors.orange) return 'Orange';
    if (color == Colors.purple) return 'Purple';
    if (color == Colors.grey) return 'Grey';
    return 'Color';
  }

  Widget _buildExercisesTab() {
    final exercises = widget.lesson.exercises;
    if (exercises.isEmpty) {
      return const _EmptyWorkspace(
        icon: Icons.school_outlined,
        title: 'Guided exercise coming soon',
        message:
            'This lesson remains fully editable while its exercise is being prepared.',
      );
    }
    final index = _exerciseIndex.clamp(0, exercises.length - 1);
    final exercise = exercises[index];
    final result = const ExerciseService().evaluate(exercise, _properties);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        if (exercises.length > 1)
          DropdownButtonFormField<int>(
            // ignore: deprecated_member_use
            value: index,
            decoration: const InputDecoration(
              labelText: 'Exercise',
              border: OutlineInputBorder(),
            ),
            items: [
              for (var i = 0; i < exercises.length; i++)
                DropdownMenuItem(value: i, child: Text(exercises[i].title)),
            ],
            onChanged: (value) => setState(() {
              _exerciseIndex = value ?? 0;
              _showHint = false;
              _showSolution = false;
            }),
          ),
        const SizedBox(height: 16),
        Text(exercise.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        Text(exercise.prompt),
        const SizedBox(height: 16),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: result.complete
                ? Colors.green.withValues(alpha: .12)
                : Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            result.complete
                ? 'Exercise complete — well done!'
                : 'In progress: ${result.remainingProperties.join(', ')}',
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () {
            setState(() => _tab = 0);
          },
          icon: const Icon(Icons.edit_outlined),
          label: const Text('Start exercise'),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: [
            TextButton.icon(
              onPressed: () => setState(() => _showHint = !_showHint),
              icon: const Icon(Icons.lightbulb_outline),
              label: const Text('Hint'),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _showSolution = !_showSolution),
              icon: const Icon(Icons.code),
              label: const Text('Solution'),
            ),
          ],
        ),
        if (_showHint)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(exercise.hint),
            ),
          ),
        if (_showSolution)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SelectableText(exercise.solution),
            ),
          ),
      ],
    );
  }

  Widget _buildAccessibilityTab() {
    final rules = widget.lesson.accessibilityRules;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        Text(
          'Accessibility review',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text(
          'Configuration checks complement manual testing with screen readers and large text.',
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => setState(() => _isAuditing = true),
          icon: const Icon(Icons.fact_check_outlined),
          label: const Text('Run checks'),
        ),
        const SizedBox(height: 16),
        if (!_isAuditing)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Run checks against the current property values.'),
            ),
          )
        else if (rules.isEmpty)
          const _EmptyWorkspace(
            icon: Icons.accessibility_new,
            title: 'Manual review recommended',
            message:
                'Check semantics, keyboard navigation, touch targets, contrast, and 200% text scaling.',
          )
        else
          ...const AccessibilityAuditService()
              .audit(widget.lesson, _properties)
              .map(
                (finding) => Card(
                  child: ListTile(
                    leading: Icon(
                      finding.passed
                          ? Icons.check_circle_outline
                          : Icons.warning_amber_rounded,
                      color: finding.passed ? Colors.green : Colors.orange,
                    ),
                    title: Text(finding.title),
                    subtitle: Text(finding.detail),
                  ),
                ),
              ),
      ],
    );
  }

  Future<void> _share() async {
    final payload = widget.sharingService.createPayload(_config, _properties);
    final value = widget.sharingService.createWebUrl(
      payload,
      _config.widgetName,
    );
    await widget.sharingService.copyToClipboard(value);
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Shareable example ready'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Only the widget name and validated properties are included—no executable code.',
            ),
            const SizedBox(height: 12),
            SelectableText(value, maxLines: 4),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
          FilledButton(
            onPressed: () {
              _copy(value, 'Share link copied.');
              Navigator.pop(context);
            },
            child: const Text('Copy'),
          ),
        ],
      ),
    );
  }

  Future<void> _copy(String value, String message) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _EmptyWorkspace extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const _EmptyWorkspace({
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 42, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
