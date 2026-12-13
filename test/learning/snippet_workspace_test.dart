import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syntexa2/blocs/sandbox/sandbox_bloc.dart';
import 'package:syntexa2/blocs/sandbox/sandbox_event.dart';
import 'package:syntexa2/widgets/practical_playground.dart';

void main() {
  testWidgets('existing playground opens workspace and applies edits', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    final bloc = SandboxBloc()..add(const LoadWidgetSandbox('ElevatedButton'));
    addTearDown(bloc.close);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider.value(
            value: bloc,
            child: const PracticalPlayground(widgetName: 'ElevatedButton'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Properties'), findsOneWidget);
    await tester.tap(
      find.byTooltip(
        'Open editable snippet, exercises, and accessibility tools',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('ElevatedButton workspace'), findsOneWidget);
    expect(find.text('Generated Dart'), findsOneWidget);
    await tester.tap(find.text('Exercises'));
    await tester.pumpAndSettle();
    expect(find.text('Design a readable action'), findsOneWidget);
    await tester.tap(find.text('Accessibility'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Run checks'));
    await tester.pumpAndSettle();
    expect(find.text('Text and icon contrast'), findsOneWidget);
    await tester.tap(find.byTooltip('Close workspace'));
    await tester.pumpAndSettle();
    expect(find.text('Properties'), findsOneWidget);
  });
}
