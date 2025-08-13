class CalculatorService {
  double? calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '−':
      case '-':
        return a - b;
      case '×':
      case '*':
        return a * b;
      case '÷':
      case '/':
        if (b == 0) return null;
        return a / b;
    }
    return null;
  }

  String formatResult(double value) {
    if (value.isNaN || value.isInfinite) return 'Error';
    final isInt = value == value.roundToDouble();
    return isInt
        ? value.toInt().toString()
        : _trimTrailingZeros(value.toString());
  }

  String _trimTrailingZeros(String s) {
    if (!s.contains('.')) return s;
    s = s.replaceFirst(RegExp(r'\.0+'), '.0');
    while (s.contains('.') && (s.endsWith('0') || s.endsWith('.'))) {
      s = s.substring(0, s.length - 1);
      if (s.endsWith('.')) {
        s = s.substring(0, s.length - 1);
        break;
      }
    }
    return s;
  }
}
