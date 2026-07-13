import 'package:flutter/material.dart';
import 'package:ict_hub_task3/widgets/build_input_field.dart';
import 'package:ict_hub_task3/widgets/build_input_field.dart';
import 'package:ict_hub_task3/widgets/build_social_button.dart';
import 'package:ict_hub_task3/widgets/build_social_button.dart';

import '../const/colors.dart';

class LoginScreenv3 extends StatelessWidget {
  const LoginScreenv3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BasicColors.Primary_color,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Log in and start chatting',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: BasicColors.Secondary_color,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(fontSize: 16, color: BasicColors.Secondary_color),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Sign up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0091FF),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              const Text(
                'Log in with',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: BasicColors.Secondary_color,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: BuildSocialButton(
                      icon:  Icon(Icons.g_mobiledata, size: 44, color: Colors.red),
                      label: 'Google',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: BuildSocialButton(
                      icon:  Icon(Icons.facebook, size: 32, color: Color(0xFF1877F2)),
                      label: 'Facebook',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  const Expanded(child: Divider(color: Color(0xFFEAEAEA), thickness: 1.5)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: BasicColors.Secondary_color.withOpacity(0.4),
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Color(0xFFEAEAEA), thickness: 1.5)),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Email address or username',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: BasicColors.Secondary_color,
                ),
              ),
              const SizedBox(height: 8),
              BuildInputField(hintText: ''),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: BasicColors.Secondary_color,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Row(
                      children: [
                        Icon(Icons.visibility_outlined, size: 18, color: Color(0xFF0091FF)),
                        SizedBox(width: 4),
                        Text(
                          'Show',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF0091FF),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              BuildInputField(obscureText: true, hintText: '',),
              const SizedBox(height: 16),
              // رابط نسيت كلمة المرور جهة اليمين
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: const Text(
                    'Forgot your password?',
                    style: TextStyle(
                      color: Color(0xFF0091FF),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0091FF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Log In',
                    style: TextStyle(
                      color: BasicColors.Primary_color,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(fontSize: 13, color: BasicColors.Secondary_color.withOpacity(0.6), height: 1.4),
                      children: const [
                        TextSpan(text: "By signing in with an account, you agree to SO's "),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(decoration: TextDecoration.underline, color: BasicColors.Secondary_color),
                        ),
                        TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy.',
                          style: TextStyle(decoration: TextDecoration.underline, color: BasicColors.Secondary_color),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  }
