import 'package:flutter/material.dart';

class BuildinputField extends StatelessWidget {
  final String hintText;
  final Widget child;

  const BuildinputField({
    super.key,
    required this.hintText,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF3A3A3A) : Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
      ),
      child: child,
    );
  }
}
