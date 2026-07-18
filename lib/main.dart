import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icthub_task4/cubit/auth_cubit.dart';
import 'package:icthub_task4/cubit/state.dart';
import 'UI_Screens/products_screen.dart';
import 'UI_Screens/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            themeMode: cubit.themeMode,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            home: const SignInScreen(),
            routes: {
              '/products': (context) => const ProductsScreen(),
            },
          );
        },
      ),
    );
  }
}
