import 'package:flutter/material.dart';
import '../widgets/auth_card.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const AuthCard(isSignUp: true),
    );
  }
}
