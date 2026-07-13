import 'package:flutter/material.dart';
import 'package:ict_hub_task3/const/colors.dart';
import 'package:ict_hub_task3/const/colors.dart';
import 'package:ict_hub_task3/const/colors.dart';
import 'package:ict_hub_task3/const/colors.dart';
import 'package:ict_hub_task3/const/colors.dart';
import 'package:ict_hub_task3/widgets/build_input_field.dart';
import 'package:ict_hub_task3/widgets/build_input_field.dart';
import 'package:ict_hub_task3/widgets/build_social_button.dart';

class LoginScreenDesign2 extends StatelessWidget {
  const LoginScreenDesign2({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: BasicColors.Primary_color,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0091FF),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.sentiment_satisfied_alt_rounded,
                      size: 80,
                      color: BasicColors.Primary_color,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Welcome back!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: BasicColors.Secondary_color,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 40),
              BuildInputField(hintText: 'Email'),
              const SizedBox(height: 16),
              BuildInputField(
                hintText: 'Password',
                obscureText: true,
                suffixIcon: const Icon(Icons.visibility, color: BasicColors.Secondary_color),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(
                      color: BasicColors.Secondary_color,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 64,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login_Screen v3');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0091FF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      color: BasicColors.Primary_color,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  const Expanded(child: Divider(color: Color(0xFFDCDCDC), thickness: 1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'or',
                      style: TextStyle(
                        fontSize: 16,
                        color: BasicColors.Secondary_color.withOpacity(0.6),
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Color(0xFFDCDCDC), thickness: 1)),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: BasicColors.Primary_color,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1.2, color: BasicColors.Secondary_color),
                    ),
                    child: const Center(
                      child: Icon(Icons.facebook, size: 32, color: Color(0xFF1877F2)),
                    ),
                  ),
                  const SizedBox(width: 20),

                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: BasicColors.Primary_color,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1.2, color: BasicColors.Secondary_color),
                    ),
                    child: const Center(
                      child: Icon(Icons.g_mobiledata, size: 44, color: Colors.red),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: BasicColors.Primary_color,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1.2, color: BasicColors.Secondary_color),
                    ),
                    child: const Center(
                      child: Icon(Icons.apple, size: 32, color: BasicColors.Secondary_color),
                    ),
                  ),
                ],
              ),
               SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(fontSize: 16, color: BasicColors.Secondary_color),
                  ),
                  GestureDetector(
                    onTap: () {

                    },
                    child: const Text(
                      'Sign up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: BasicColors.Secondary_color,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  }

