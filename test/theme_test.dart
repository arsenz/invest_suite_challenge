import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';


void main() {
  group('ThemeCubit', () {
    late ThemeCubit themeCubit;

    setUp(() {
      themeCubit = ThemeCubit();
    });

    tearDown(() {
      themeCubit.close();
    });

    test('initial state is false (Retail Theme)', () {
      expect(themeCubit.state, false);
    });

    blocTest<ThemeCubit, bool>(
      'emits [true] when toggleTheme is called',
      build: () => themeCubit,
      act: (cubit) => cubit.toggleTheme(),
      expect: () => [true],
    );

    blocTest<ThemeCubit, bool>(
      'emits [true, false] when toggleTheme is called twice',
      build: () => themeCubit,
      act: (cubit) {
        cubit.toggleTheme();
        cubit.toggleTheme();
      },
      expect: () => [true, false],
    );
  });
}