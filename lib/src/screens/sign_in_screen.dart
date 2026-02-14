import 'package:flutter/material.dart';
import '../widgets/auth_card.dart';

class MainScreen extends StatelessWidget{ 
  const MainScreen ({super.key});
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Sign In')
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: const Column(
          children: [
            AuthCard(isSignUp: true,)
          ],
        ),
      )
    );
  }
}
