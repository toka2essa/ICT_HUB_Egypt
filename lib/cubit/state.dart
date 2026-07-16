import 'package:flutter/material.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {}

class AuthError extends AuthState {
  final String errorMessage;
  AuthError({required this.errorMessage});
}

class PasswordVisibilityChanged extends AuthState {
  final bool isObscured;
  PasswordVisibilityChanged({required this.isObscured});
}

class ThemeChanged extends AuthState {
  final ThemeMode themeMode;
  ThemeChanged({required this.themeMode});
}