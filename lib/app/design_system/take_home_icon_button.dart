import 'package:flutter/material.dart';
import 'package:take_home/app/styles.dart';

class TakeHomeIconButton extends StatelessWidget {
  const TakeHomeIconButton({
    required this.onTap,
    required this.isLoading,
    super.key,
  });
  final VoidCallback onTap;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(
          TakeHomeColors.buttonBackgroundColor,
        ),
      ),
      child: isLoading
          ? const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(),
            )
          : Icon(
              Icons.send,
              size: 16,
              color: TakeHomeColors.iconColor,
            ),
    );
  }
}
