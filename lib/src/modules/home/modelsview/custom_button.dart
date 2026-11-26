import 'dart:core';
import 'package:flutter/material.dart';

import '../../../models/styles.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color? color;
  final String value;
  final ValueNotifier<String> groupValue;
  final Function(String?)? onChanged;

  const CustomButton({
    super.key,
    required this.title,
    required this.value,
    required this.groupValue,
    this.onChanged,
    this.color,
  });

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: groupValue,
    builder: (context, groupValueNotifier, _) => Padding(
      padding: const EdgeInsets.all(6),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: value == groupValueNotifier
              ? const Color(0xFFE8F3EF)
              : Colors.white,
          foregroundColor: const Color(0xFF173D38),
          side: BorderSide(
            color: value == groupValueNotifier
                ? (color ?? headerColor)
                : const Color(0xFFDCE8E3),
            width: value == groupValueNotifier ? 2 : 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        ),
        child: Row(
          children: [
            Icon(
              value == groupValueNotifier
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
          ],
        ),
        onPressed: () {
          if (groupValue.value == value) {
            groupValue.value = "";
          } else {
            groupValue.value = value;
          }
          if (onChanged != null) onChanged!(groupValue.value);
        },
      ),
    ),
  );
}
