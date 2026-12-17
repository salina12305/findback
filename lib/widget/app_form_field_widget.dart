import 'package:flutter/material.dart';

class AppFormField extends StatelessWidget {
  const AppFormField({
    super.key,
    required this.label,
    required this.child,
    this.gapHeight = 8,
  });

  final String label;
  final Widget child;
  final double gapHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E1E1E),
          ),
        ),
        SizedBox(height: gapHeight),
        child,
      ],
    );
  }
}

InputDecoration buildFieldDecoration({
  required String hintText,
  Color brandPurple = const Color(0xFF6B4272),
  Widget? suffixIcon,
  EdgeInsetsGeometry contentPadding = const EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 14,
  ),
}) {
  final baseBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
  );

  return InputDecoration(
    hintText: hintText,
    hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF777777)),
    contentPadding: contentPadding,
    suffixIcon: suffixIcon,
    border: baseBorder,
    enabledBorder: baseBorder,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: brandPurple),
    ),
  );
}
