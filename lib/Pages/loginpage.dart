import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25.5),
        child: Column(
          children: [
            TextField(controller: nameController),
            const SizedBox(height: 10.5),
            TextField(controller: emailController),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                context.goNamed('home');
              },
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
