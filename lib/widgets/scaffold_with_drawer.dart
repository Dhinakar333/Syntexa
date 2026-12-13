import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/navigation/navigation_bloc.dart';
import '../blocs/navigation/navigation_event.dart';
import '../screens/widget_detail_screen.dart';
import 'app_drawer.dart';

class ScaffoldWithDrawer extends StatelessWidget {
  final PreferredSizeWidget appBar;
  final Widget body;
  final bool isRoot;

  const ScaffoldWithDrawer({
    super.key,
    required this.appBar,
    required this.body,
    this.isRoot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      drawer: AppDrawer(
        onNavigate: (widgetName) {
          context.read<NavigationBloc>().add(UpdateActiveWidget(widgetName));
          if (isRoot) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    WidgetDetailScreen(widgetName: widgetName),
              ),
            );
          }
        },
      ),
      body: body,
    );
  }
}
