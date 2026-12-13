import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets.dart'; // provides groupedWidgets
import '../blocs/navigation/navigation_bloc.dart';
import '../blocs/navigation/navigation_state.dart';
import '../blocs/theme/theme_bloc.dart';
import '../blocs/theme/theme_event.dart';
import '../blocs/theme/theme_state.dart';

class AppDrawer extends StatefulWidget {
  final Function(String) onNavigate;
  final bool isPermanent;

  const AppDrawer({
    super.key,
    required this.onNavigate,
    this.isPermanent = false,
  });

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      elevation: widget.isPermanent ? 0 : null,
      shape: widget.isPermanent ? const RoundedRectangleBorder() : null,
      child: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          final activeWidget = state.activeWidgetName;

          return Column(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                ),
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/syntexalogo.png",
                      height: 52,
                      width: 52,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Widget Vault",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Quick filter within drawer
                    SizedBox(
                      height: 36,
                      child: TextField(
                        onChanged: (val) => setState(
                          () => _searchQuery = val.trim().toLowerCase(),
                        ),
                        decoration: InputDecoration(
                          hintText: "Filter widgets...",
                          hintStyle: const TextStyle(fontSize: 12),
                          prefixIcon: const Icon(Icons.search, size: 16),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 0,
                          ),
                          filled: true,
                          fillColor: theme.colorScheme.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: groupedWidgets.entries.map((category) {
                    final filteredWidgets = category.value.keys.where((w) {
                      if (_searchQuery.isEmpty) return true;
                      return w.toLowerCase().contains(_searchQuery);
                    }).toList();

                    if (filteredWidgets.isEmpty) return const SizedBox.shrink();

                    final isCategoryActive = category.value.keys.contains(
                      activeWidget,
                    );

                    return ExpansionTile(
                      key: PageStorageKey(category.key),
                      title: Text(
                        category.key,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      initiallyExpanded:
                          isCategoryActive || _searchQuery.isNotEmpty,
                      children: filteredWidgets.map((widgetName) {
                        final isWidgetActive = widgetName == activeWidget;
                        return MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: ListTile(
                            dense: true,
                            contentPadding: const EdgeInsets.only(
                              left: 32,
                              right: 16,
                            ),
                            title: Text(
                              widgetName,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: isWidgetActive
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            selected: isWidgetActive,
                            selectedTileColor:
                                theme.colorScheme.primaryContainer,
                            selectedColor: theme.colorScheme.onPrimaryContainer,
                            onTap: () {
                              if (!widget.isPermanent) {
                                Navigator.pop(
                                  context,
                                ); // close drawer on mobile/modal
                              }
                              widget.onNavigate(widgetName);
                            },
                          ),
                        );
                      }).toList(),
                    );
                  }).toList(),
                ),
              ),
              const Divider(height: 1),
              BlocBuilder<ThemeBloc, ThemeState>(
                builder: (context, themeState) {
                  return SwitchListTile(
                    dense: true,
                    title: const Text(
                      'Dark Mode',
                      style: TextStyle(fontSize: 14),
                    ),
                    secondary: Icon(
                      themeState.themeMode == ThemeMode.dark
                          ? Icons.dark_mode
                          : Icons.light_mode,
                      size: 20,
                    ),
                    value: themeState.themeMode == ThemeMode.dark,
                    onChanged: (_) =>
                        context.read<ThemeBloc>().add(ToggleTheme()),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
