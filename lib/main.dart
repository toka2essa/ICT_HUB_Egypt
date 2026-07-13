import 'package:flutter/material.dart';
import 'package:ict_hub_task3/Auth/login_screen.dart';
import 'package:ict_hub_task3/Auth/login_screenv3.dart';

import 'Auth/login_screen_design2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
      routes: {
        '/login_Screen_v2': (context) => const LoginScreenDesign2(),
        '/login_Screen v3': (context) => const LoginScreenv3(),
      },
    );
  }
}