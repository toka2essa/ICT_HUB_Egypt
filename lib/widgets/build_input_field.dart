import 'package:flutter/material.dart';
import 'package:ict_hub_task3/const/colors.dart';

class BuildInputField extends StatelessWidget {
  const BuildInputField({super.key, required this.hintText, this.obscureText = false, this.suffixIcon});
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;


  @override
  Widget build(BuildContext context) {
    return
      TextField(
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle:  TextStyle(color:BasicColors.Secondary_color, fontSize: 16),
          filled: true,
          fillColor: BasicColors.Primary_color,
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color:  BasicColors.Secondary_color, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color:  BasicColors.Secondary_color, width: 2),
          ),
        ),
      );
  }
}
