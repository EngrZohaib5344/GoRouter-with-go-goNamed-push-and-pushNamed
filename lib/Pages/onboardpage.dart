import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Onboarding-Screen'),
      ),
      body: Center(
        child: TextButton(
          onPressed: () {
            context.goNamed('login');
          },
          child: Text(
            'Skip',
            style: TextStyle(color: Colors.deepPurple, fontSize: 15.5),
          ),
        ),
      ),
    );
  }
}
