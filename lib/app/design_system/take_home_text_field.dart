import 'package:flutter/material.dart';
import 'package:take_home/app/styles.dart';

class TakeHomeTextField extends StatelessWidget {
  const TakeHomeTextField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      textAlignVertical: TextAlignVertical.center,
      controller: controller,
      style: Theme.of(context).textTheme.titleMedium,
      decoration: InputDecoration(
        border: InputBorder.none,
        contentPadding: const EdgeInsets.only(
          left: 12,
          right: 12,
          top: 4,
          bottom: 4,
        ),
        filled: true,
        fillColor: TakeHomeColors.inputBackgroundColor,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(
            100,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 2),
          borderRadius: BorderRadius.circular(
            100,
          ),
        ),
      ),
    );
  }
}
