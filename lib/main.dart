import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syntexa2/widgets.dart';
import 'blocs/sandbox/sandbox_bloc.dart';
import 'screens/widget_detail_screen.dart';
import 'blocs/sandbox/sandbox_event.dart';
import 'blocs/navigation/navigation_bloc.dart';
import 'blocs/navigation/navigation_event.dart';
import 'blocs/theme/theme_bloc.dart';
import 'blocs/theme/theme_state.dart';
import 'core/app_theme.dart';
import 'core/responsive/responsive_layout.dart';
import 'widgets/scaffold_with_drawer.dart';
import 'widgets/common/hover_builder.dart';
import 'data/sandbox_registry.dart';
import 'models/learning/shared_example.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SandboxBloc()),
        BlocProvider(create: (_) => NavigationBloc()),
        BlocProvider(create: (_) => ThemeBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: "Syntexa - Flutter Widget Guide",
            home: const HomePage(),
            onGenerateRoute: _onGenerateRoute,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeState.themeMode,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    ),
  );
}

Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
  final uri = Uri.parse(settings.name ?? '/');
  if (uri.path != '/widget') return null;
  final name = uri.queryParameters['name'];
  if (name == null || !sandboxRegistry.containsKey(name)) {
    return MaterialPageRoute<void>(builder: (_) => const HomePage());
  }
  final payload = uri.queryParameters['example'];
  final shared = payload == null
      ? null
      : SharedExample.decode(payload, sandboxRegistry);
  if (payload != null && (shared == null || shared.widgetName != name)) {
    return MaterialPageRoute<void>(
      builder: (_) => WidgetDetailScreen(widgetName: name),
    );
  }
  return MaterialPageRoute<void>(
    builder: (_) => BlocProvider(
      create: (_) {
        final bloc = SandboxBloc()..add(LoadWidgetSandbox(name));
        if (shared != null) {
          bloc.add(ImportSandboxProperties(name, shared.properties));
        }
        return bloc;
      },
      child: WidgetDetailScreen(widgetName: name),
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController widgetNameController = TextEditingController();

  static const List<String> popularWidgets = [
    'Container',
    'Column',
    'Row',
    'ListView',
    'ElevatedButton',
    'Stack',
    'AnimatedContainer',
    'TextField',
  ];

  void navigateToDetail(String widgetName) {
    final query = widgetName.trim();
    if (query.isEmpty) return;
    context.read<NavigationBloc>().add(UpdateActiveWidget(query));
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WidgetDetailScreen(widgetName: query),
      ),
    );
  }

  @override
  void dispose() {
    widgetNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWebOrDesktop = ResponsiveHelper.isWebOrDesktop(context);

    return ScaffoldWithDrawer(
      isRoot: true,
      appBar: AppBar(title: const Text("Syntexa - The Widget Guide")),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: isWebOrDesktop ? 32 : 20,
              vertical: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Image.asset(
                  "assets/syntexalogo.png",
                  height: 80,
                  width: 80,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 16),
                Text(
                  "Welcome to Flutter Syntexa!",
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  "Unlock the power of Flutter widgets with smart, searchable syntax guidance and interactive sandboxes. Whether you're on mobile or web, build with clarity and speed.",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                    color: theme.textTheme.bodyMedium?.color?.withValues(
                      alpha: 0.8,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Search Autocomplete Card
                HoverCard(
                  padding: const EdgeInsets.all(16),
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    children: [
                      Autocomplete<String>(
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          if (textEditingValue.text.isEmpty) {
                            return const Iterable<String>.empty();
                          }
                          return groupedWidgets.values
                              .expand((category) => category.keys)
                              .where(
                                (widgetName) =>
                                    widgetName.toLowerCase().contains(
                                      textEditingValue.text.toLowerCase(),
                                    ),
                              )
                              .toSet()
                              .toList();
                        },
                        onSelected: (String selectedWidget) {
                          widgetNameController.text = selectedWidget;
                          navigateToDetail(selectedWidget);
                        },
                        fieldViewBuilder:
                            (context, controller, focusNode, onFieldSubmitted) {
                              return TextField(
                                controller: controller,
                                focusNode: focusNode,
                                textInputAction: TextInputAction.search,
                                onChanged: (val) =>
                                    widgetNameController.text = val,
                                onSubmitted: (value) {
                                  navigateToDetail(value);
                                },
                                decoration: InputDecoration(
                                  labelText:
                                      "Enter widget name (e.g. Container, ListView)",
                                  prefixIcon: const Icon(Icons.search),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                ),
                              );
                            },
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              navigateToDetail(widgetNameController.text),
                          icon: const Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                          ),
                          label: const Text(
                            "Explore Widget",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Popular Widgets Quick Navigation
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Quick Discovery",
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.start,
                  children: popularWidgets.map((name) {
                    return HoverBuilder(
                      builder: (context, isHovered) {
                        return ActionChip(
                          avatar: Icon(
                            Icons.widgets_outlined,
                            size: 16,
                            color: isHovered
                                ? theme.colorScheme.primary
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                          label: Text(name),
                          backgroundColor: isHovered
                              ? theme.colorScheme.primaryContainer
                              : theme.colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.5),
                          side: BorderSide(
                            color: isHovered
                                ? theme.colorScheme.primary
                                : Colors.transparent,
                          ),
                          onPressed: () => navigateToDetail(name),
                        );
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
