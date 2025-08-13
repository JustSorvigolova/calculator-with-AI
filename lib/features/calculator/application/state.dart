class CalculatorState {
  final String display;
  final double? firstOperand;
  final String? operatorSymbol;
  final bool waitForSecondOperand;
  final bool error;

  const CalculatorState({
    this.display = '0',
    this.firstOperand,
    this.operatorSymbol,
    this.waitForSecondOperand = false,
    this.error = false,
  });

  CalculatorState copyWith({
    String? display,
    double? firstOperand,
    bool clearFirstOperand = false,
    String? operatorSymbol,
    bool clearOperator = false,
    bool? waitForSecondOperand,
    bool? error,
  }) {
    return CalculatorState(
      display: display ?? this.display,
      firstOperand: clearFirstOperand
          ? null
          : (firstOperand ?? this.firstOperand),
      operatorSymbol: clearOperator
          ? null
          : (operatorSymbol ?? this.operatorSymbol),
      waitForSecondOperand: waitForSecondOperand ?? this.waitForSecondOperand,
      error: error ?? this.error,
    );
  }
}
