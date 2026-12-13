import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syntexa2/blocs/sandbox/sandbox_bloc.dart';
import 'package:syntexa2/blocs/sandbox/sandbox_event.dart';
import 'package:syntexa2/widgets/practical_playground.dart';

void main() {
  testWidgets(
    'PracticalPlayground renders properly on mobile screen constraints',
    (WidgetTester tester) async {
      // Set mobile screen size (width: 400, height: 800)
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      final sandboxBloc = SandboxBloc();
      sandboxBloc.add(const LoadWidgetSandbox('Container'));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider.value(
              value: sandboxBloc,
              child: const PracticalPlayground(widgetName: 'Container'),
            ),
          ),
        ),
      );

      // Pump to process BLoC event and build
      await tester.pumpAndSettle();

      // Verify key sections are present without any RenderFlex/RenderStack exceptions
      expect(find.text('Properties'), findsOneWidget);
      expect(find.text('LIVE PREVIEW'), findsOneWidget);
      expect(find.text('GENERATED CODE'), findsOneWidget);

      sandboxBloc.close();
    },
  );
}
