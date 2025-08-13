import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../calculator/application/providers.dart';
import '../widgets/display.dart';
import '../widgets/keypad.dart';

class CalculatorPage extends ConsumerWidget {
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;
  const CalculatorPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorStateProvider);
    final controller = ref.read(calculatorStateProvider.notifier);

    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) => _onKeyEvent(event, controller),
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              const Icon(Icons.calculate_rounded),
              const SizedBox(width: 8),
              Text(
                'Калькулятор',
                style: GoogleFonts.montserrat(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          backgroundColor:
              Theme.of(context).appBarTheme.backgroundColor ??
              (Theme.of(context).brightness == Brightness.dark
                  ? Colors.indigo.shade700
                  : Colors.indigo),
          foregroundColor:
              Theme.of(context).appBarTheme.foregroundColor ?? Colors.white,
          actions: [
            Row(
              children: [
                const Icon(Icons.light_mode),
                Switch(value: isDark, onChanged: onToggleTheme),
                const Icon(Icons.dark_mode),
                const SizedBox(width: 8),
              ],
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              const Divider(height: 1),
              Expanded(
                flex: 2,
                child: Display(
                  expression: ref
                      .read(calculatorStateProvider.notifier)
                      .expressionText,
                  value: state.display,
                ),
              ),
              const Divider(height: 1),
              const Expanded(flex: 5, child: Keypad()),
            ],
          ),
        ),
      ),
    );
  }

  KeyEventResult _onKeyEvent(KeyEvent event, dynamic controller) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final String? character = event.character;
    final LogicalKeyboardKey key = event.logicalKey;

    if (character != null && RegExp(r'^[0-9]$').hasMatch(character)) {
      controller.inputDigit(character);
      return KeyEventResult.handled;
    }
    if (character == '.' || character == ',') {
      controller.inputDecimal();
      return KeyEventResult.handled;
    }
    switch (character) {
      case '+':
        controller.setOperator('+');
        return KeyEventResult.handled;
      case '-':
        controller.setOperator('−');
        return KeyEventResult.handled;
      case '*':
        controller.setOperator('×');
        return KeyEventResult.handled;
      case '/':
        controller.setOperator('÷');
        return KeyEventResult.handled;
      case '%':
        controller.percent();
        return KeyEventResult.handled;
      case '=':
        controller.equals();
        return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      controller.equals();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.backspace ||
        key == LogicalKeyboardKey.delete) {
      controller.backspace();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      controller.clearAll();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }
}
