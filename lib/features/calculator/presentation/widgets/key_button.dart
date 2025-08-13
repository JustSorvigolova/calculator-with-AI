import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum HapticIntensity { light, medium }

class KeyButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? background;
  final Color? foreground;
  final int flex;
  final HapticIntensity haptic;

  const KeyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.background,
    this.foreground,
    this.flex = 1,
    this.haptic = HapticIntensity.light,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: background,
            foregroundColor: foreground,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 0,
          ),
          onPressed: () {
            SystemSound.play(SystemSoundType.click);
            HapticFeedback.vibrate();
            if (haptic == HapticIntensity.medium) {
              HapticFeedback.mediumImpact();
            } else {
              HapticFeedback.selectionClick();
            }
            onPressed();
          },
          child: Text(
            label,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
