import 'package:flutter/material.dart';
import 'package:take_home/app/styles.dart';

class TakeHomeButton extends StatelessWidget {
  const TakeHomeButton({
    required this.onTap,
    required this.label,
    this.isDisabled = false,
    super.key,
  });
  final VoidCallback onTap;
  final String label;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isDisabled ? null : onTap,
      style: _style(),
      child: Text(label),
    );
  }

  ButtonStyle _style() {
    if (isDisabled) {
      return ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(
          TakeHomeColors.buttonDisabledBackgroundColor,
        ),
      );
    }

    return ButtonStyle(
      elevation: const WidgetStatePropertyAll(0),
      backgroundColor: WidgetStatePropertyAll(
        TakeHomeColors.buttonBackgroundColor,
      ),
    );
  }
}
