import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/calculator_service.dart';
import 'state.dart';

class CalculatorController extends StateNotifier<CalculatorState> {
  final CalculatorService _service;

  CalculatorController(this._service) : super(const CalculatorState());

  String get expressionText {
    if (state.firstOperand != null && state.operatorSymbol != null) {
      final left = _service.formatResult(state.firstOperand!);
      final right = state.waitForSecondOperand ? '' : state.display;
      return right.isEmpty
          ? '$left ${state.operatorSymbol}'
          : '$left ${state.operatorSymbol} $right';
    }
    return '';
  }

  void clearAll() {
    state = const CalculatorState();
  }

  void inputDigit(String digit) {
    if (state.error) clearAll();
    if (state.waitForSecondOperand || state.display == '0') {
      state = state.copyWith(display: digit, waitForSecondOperand: false);
    } else {
      state = state.copyWith(display: state.display + digit);
    }
  }

  void inputDecimal() {
    if (state.error) clearAll();
    if (state.waitForSecondOperand) {
      state = state.copyWith(display: '0.', waitForSecondOperand: false);
    } else if (!state.display.contains('.')) {
      state = state.copyWith(display: state.display + '.');
    }
  }

  void toggleSign() {
    if (state.error) return clearAll();
    if (state.display == '0') return;
    if (state.display.startsWith('-')) {
      state = state.copyWith(display: state.display.substring(1));
    } else {
      state = state.copyWith(display: '-${state.display}');
    }
  }

  void percent() {
    if (state.error) return clearAll();
    final value = double.tryParse(state.display);
    if (value == null) return;
    final result = value / 100.0;
    state = state.copyWith(display: _service.formatResult(result));
  }

  void setOperator(String nextOperator) {
    if (state.error) return clearAll();
    final value = double.tryParse(state.display);
    if (value == null) return;
    if (state.firstOperand == null) {
      state = state.copyWith(
        firstOperand: value,
        operatorSymbol: nextOperator,
        waitForSecondOperand: true,
      );
    } else if (state.operatorSymbol != null && !state.waitForSecondOperand) {
      final computed = _service.calculate(
        state.firstOperand!,
        value,
        state.operatorSymbol!,
      );
      if (computed == null) return _setError();
      state = state.copyWith(
        display: _service.formatResult(computed),
        firstOperand: computed,
        operatorSymbol: nextOperator,
        waitForSecondOperand: true,
      );
    } else {
      state = state.copyWith(
        operatorSymbol: nextOperator,
        waitForSecondOperand: true,
      );
    }
  }

  void equals() {
    if (state.error) return clearAll();
    if (state.operatorSymbol == null || state.firstOperand == null) return;
    final value = double.tryParse(state.display);
    if (value == null) return;
    final computed = _service.calculate(
      state.firstOperand!,
      value,
      state.operatorSymbol!,
    );
    if (computed == null) return _setError();
    state = state.copyWith(
      display: _service.formatResult(computed),
      firstOperand: computed,
      operatorSymbol: null,
      waitForSecondOperand: true,
    );
  }

  void backspace() {
    if (state.error) return clearAll();
    if (state.waitForSecondOperand) return;
    if (state.display.length <= 1 ||
        (state.display.length == 2 && state.display.startsWith('-'))) {
      state = state.copyWith(display: '0');
    } else {
      state = state.copyWith(
        display: state.display.substring(0, state.display.length - 1),
      );
    }
  }

  void _setError() {
    state = state.copyWith(
      display: 'Error',
      error: true,
      waitForSecondOperand: true,
      clearOperator: true,
      clearFirstOperand: true,
    );
  }
}
