import 'package:flutter_test/flutter_test.dart';
import 'package:syntexa2/blocs/sandbox/sandbox_bloc.dart';
import 'package:syntexa2/blocs/sandbox/sandbox_event.dart';

void main() {
  test(
    'import fills missing values with defaults and regenerates Dart',
    () async {
      final bloc = SandboxBloc();
      addTearDown(bloc.close);
      bloc.add(
        const ImportSandboxProperties('ElevatedButton', {'text': 'Imported'}),
      );
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.widgetName, 'ElevatedButton');
      expect(bloc.state.currentProperties['text'], 'Imported');
      expect(bloc.state.currentProperties['elevation'], 2.0);
      expect(bloc.state.generatedCode, contains("Text('Imported')"));
    },
  );

  test('unknown shared widget leaves the current state untouched', () async {
    final bloc = SandboxBloc();
    addTearDown(bloc.close);
    final initial = bloc.state;
    bloc.add(const ImportSandboxProperties('Unknown', {'text': 'No'}));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state, initial);
  });
}
