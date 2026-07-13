import 'package:flutter/material.dart';

import '../const/colors.dart';

class BuildSocialButton extends StatelessWidget {
   BuildSocialButton({super.key,required this.icon, required this.label});
   Icon icon;
   String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: BasicColors.Primary_color,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: BasicColors.Secondary_color, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: BasicColors.Secondary_color,
            ),
          ),
        ],
      ),
    );
  }
  }

