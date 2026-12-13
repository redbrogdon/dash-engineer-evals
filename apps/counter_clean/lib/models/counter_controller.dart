import 'package:flutter/foundation.dart';

@immutable
class CounterState {
  const CounterState({
    this.value = 0,
    this.step = 1,
  });

  final int value;
  final int step;

  CounterState copyWith({int? value, int? step}) {
    return CounterState(
      value: value ?? this.value,
      step: step ?? this.step,
    );
  }
}

class CounterController extends ChangeNotifier {
  CounterController({CounterState initialState = const CounterState()})
      : _state = initialState;

  static const List<int> availableSteps = <int>[1, 5, 10];

  CounterState _state;

  CounterState get state => _state;

  void increment() {
    _state = _state.copyWith(value: _state.value + _state.step);
    notifyListeners();
  }

  void decrement() {
    _state = _state.copyWith(value: _state.value - _state.step);
    notifyListeners();
  }

  void selectStep(int step) {
    if (!availableSteps.contains(step) || step == _state.step) {
      return;
    }
    _state = _state.copyWith(step: step);
    notifyListeners();
  }

  void reset() {
    if (_state.value == 0) {
      return;
    }
    _state = _state.copyWith(value: 0);
    notifyListeners();
  }
}
