import 'package:flutter/material.dart';
import 'package:ict_hub_task3/widgets/build_social_button.dart';
import 'package:ict_hub_task3/widgets/build_social_button.dart';
import 'package:ict_hub_task3/widgets/build_social_button.dart';

import '../const/colors.dart';
import '../widgets/build_input_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BasicColors.Primary_color,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Welcome to SO.',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: BasicColors.Secondary_color,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 40),
                BuildSocialButton(
                icon: const Icon(Icons.g_mobiledata, size: 36, color: Colors.red),
                label: 'Login with Google',
              ),
              const SizedBox(height: 16),
                BuildSocialButton(
                icon: const Icon(Icons.apple, size: 26, color: BasicColors.Secondary_color),
                label: 'Login with Apple',
              ),
              const SizedBox(height: 16),
                BuildSocialButton(
                icon: const Icon(Icons.facebook, size: 26, color: Color(0xFF1877F2)),
                label: 'Login with Facebook',
              ),
              const SizedBox(height: 24),
              const Text(
                'or by email',
                style: TextStyle(
                  fontSize: 16,
                  color: BasicColors.Secondary_color,
                ),
              ),
              const SizedBox(height: 24),
              BuildInputField(hintText: 'Email Address'),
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
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login_Screen_v2');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0091FF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign In',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(fontSize: 16, color: BasicColors.Secondary_color),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Create an account',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0091FF),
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
