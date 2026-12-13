import 'package:flutter_test/flutter_test.dart';
import 'package:syntexa2/blocs/navigation/navigation_bloc.dart';
import 'package:syntexa2/blocs/navigation/navigation_event.dart';

void main() {
  group('NavigationBloc Tests', () {
    late NavigationBloc bloc;

    setUp(() {
      bloc = NavigationBloc();
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state has empty widget', () {
      expect(bloc.state.activeWidgetName, '');
      expect(bloc.state.currentIndex, 0);
    });

    test(
      'UpdateActiveWidget resolves widget and emits correct indices',
      () async {
        bloc.add(const UpdateActiveWidget('Container'));
        await expectLater(
          bloc.stream,
          emits(
            predicate<dynamic>((state) {
              return state.activeWidgetName == 'Container' &&
                  state.currentIndex == 0 &&
                  state.canGoPrevious == false &&
                  state.canGoNext == true;
            }),
          ),
        );
      },
    );

    test(
      'NavigateNextWidget moves forward and NavigatePreviousWidget moves backward',
      () async {
        bloc.add(const UpdateActiveWidget('Container'));
        await Future.delayed(const Duration(milliseconds: 50));

        bloc.add(const NavigateNextWidget());
        await expectLater(
          bloc.stream,
          emits(
            predicate<dynamic>((state) {
              return state.currentIndex == 1 && state.canGoPrevious == true;
            }),
          ),
        );

        bloc.add(const NavigatePreviousWidget());
        await expectLater(
          bloc.stream,
          emits(
            predicate<dynamic>((state) {
              return state.currentIndex == 0 && state.canGoPrevious == false;
            }),
          ),
        );
      },
    );
  });
}
