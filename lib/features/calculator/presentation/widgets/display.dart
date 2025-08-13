import 'package:flutter/material.dart';

class Display extends StatelessWidget {
  final String expression;
  final String value;

  const Display({super.key, required this.expression, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomRight,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (expression.isNotEmpty)
            Text(
              expression,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 20,
                color: Theme.of(
                  context,
                ).textTheme.bodyMedium?.color?.withOpacity(0.7),
              ),
            ),
          if (expression.isNotEmpty) const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              key: const Key('display_text'),
              value,
              maxLines: 1,
              style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
