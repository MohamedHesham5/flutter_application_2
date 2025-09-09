import 'package:flutter_bloc/flutter_bloc.dart';

class CounterState {
  final int a;
  final int b;
  const CounterState({this.a = 0, this.b = 0});

  CounterState copyWith({int? a, int? b}) =>
      CounterState(a: a ?? this.a, b: b ?? this.b);
}

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState());

  void incA() => emit(state.copyWith(a: state.a + 1));
  void decA() => emit(state.copyWith(a: state.a - 1));
  void incB() => emit(state.copyWith(b: state.b + 1));
  void decB() => emit(state.copyWith(b: state.b - 1));
  void reset() => emit(const CounterState());
}
