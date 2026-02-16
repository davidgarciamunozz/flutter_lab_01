import 'package:flutter/material.dart';
import '../widgets/auth_card.dart';

class MainScreen extends StatelessWidget{ 
  const MainScreen ({super.key});
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: const AuthCard(isSignUp: true)
    );
  }
}
