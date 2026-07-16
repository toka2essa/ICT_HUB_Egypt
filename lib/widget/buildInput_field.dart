import 'package:flutter/material.dart';

class BuildinputField extends StatelessWidget {
  const BuildinputField({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: const Color(0xFFE5E5E5),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
      BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 6,
      offset: const Offset(0, 3),
    ),
    const BoxShadow(
    color: Colors.white,
    blurRadius: 4,
    offset: Offset(-2, -2))]),
      child: child,);

  }
}
