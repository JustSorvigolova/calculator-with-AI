import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/calculator_service.dart';
import 'state.dart';
import 'controller.dart';

final calculatorServiceProvider = Provider<CalculatorService>((ref) {
  return CalculatorService();
});

final calculatorStateProvider =
    StateNotifierProvider<CalculatorController, CalculatorState>((ref) {
      final service = ref.read(calculatorServiceProvider);
      return CalculatorController(service);
    });
