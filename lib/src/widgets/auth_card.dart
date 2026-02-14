import 'package:flutter/material.dart';

class AuthCard extends StatelessWidget {
  final bool isSignUp;

  const AuthCard({
    super.key,
    required this.isSignUp,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Image.asset(
                isSignUp ? 'assets/sign_up_img.png' : 'assets/sign_in_img.png',
              ),
              Column(
                children: [
                  Text('Let\'s start!'),
                  Text('Please provide your data')
                ],
              )
            ],
          ),
        )
    );
  }
}