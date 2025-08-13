import 'package:flutter/material.dart';
import '../../../calculator/application/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'key_button.dart';

class Keypad extends ConsumerWidget {
  const Keypad({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(calculatorStateProvider.notifier);
    final Color operatorColor = Colors.orange;
    final Color functionBg = Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade800
        : Colors.grey.shade200;
    final Color digitBg = Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade900
        : Colors.grey.shade100;

    return Column(
      children: [
        _row([
          KeyButton(
            label: 'C',
            background: functionBg,
            onPressed: controller.clearAll,
          ),
          KeyButton(
            label: '±',
            background: functionBg,
            onPressed: controller.toggleSign,
          ),
          KeyButton(
            label: '%',
            background: functionBg,
            onPressed: controller.percent,
          ),
          KeyButton(
            label: '÷',
            background: operatorColor,
            foreground: Colors.white,
            onPressed: () => controller.setOperator('÷'),
            haptic: HapticIntensity.medium,
          ),
        ]),
        _row([
          KeyButton(
            label: '7',
            background: digitBg,
            onPressed: () => controller.inputDigit('7'),
          ),
          KeyButton(
            label: '8',
            background: digitBg,
            onPressed: () => controller.inputDigit('8'),
          ),
          KeyButton(
            label: '9',
            background: digitBg,
            onPressed: () => controller.inputDigit('9'),
          ),
          KeyButton(
            label: '×',
            background: operatorColor,
            foreground: Colors.white,
            onPressed: () => controller.setOperator('×'),
            haptic: HapticIntensity.medium,
          ),
        ]),
        _row([
          KeyButton(
            label: '4',
            background: digitBg,
            onPressed: () => controller.inputDigit('4'),
          ),
          KeyButton(
            label: '5',
            background: digitBg,
            onPressed: () => controller.inputDigit('5'),
          ),
          KeyButton(
            label: '6',
            background: digitBg,
            onPressed: () => controller.inputDigit('6'),
          ),
          KeyButton(
            label: '−',
            background: operatorColor,
            foreground: Colors.white,
            onPressed: () => controller.setOperator('−'),
            haptic: HapticIntensity.medium,
          ),
        ]),
        _row([
          KeyButton(
            label: '1',
            background: digitBg,
            onPressed: () => controller.inputDigit('1'),
          ),
          KeyButton(
            label: '2',
            background: digitBg,
            onPressed: () => controller.inputDigit('2'),
          ),
          KeyButton(
            label: '3',
            background: digitBg,
            onPressed: () => controller.inputDigit('3'),
          ),
          KeyButton(
            label: '+',
            background: operatorColor,
            foreground: Colors.white,
            onPressed: () => controller.setOperator('+'),
            haptic: HapticIntensity.medium,
          ),
        ]),
        _row([
          KeyButton(
            label: '⌫',
            background: functionBg,
            onPressed: controller.backspace,
          ),
          KeyButton(
            label: '0',
            background: digitBg,
            flex: 2,
            onPressed: () => controller.inputDigit('0'),
          ),
          KeyButton(
            label: '.',
            background: digitBg,
            onPressed: controller.inputDecimal,
          ),
          KeyButton(
            label: '=',
            background: operatorColor,
            foreground: Colors.white,
            onPressed: controller.equals,
            haptic: HapticIntensity.medium,
          ),
        ]),
      ],
    );
  }

  Widget _row(List<Widget> children) {
    return Expanded(child: Row(children: children));
  }
}
