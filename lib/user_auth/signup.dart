import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/user_auth/uihelper.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> signUp(
    BuildContext context,
    String email,
    String password,
  ) async {
    if (email.isEmpty || password.isEmpty) {
      UIHelper.CustomAlertBox(context, "Please enter Required fields");
      return;
    }

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // ignore: use_build_context_synchronously
      Navigator.pushNamed(context, '/login');
    } on FirebaseAuthException catch (e) {
      // ignore: use_build_context_synchronously
      UIHelper.CustomAlertBox(context, e.code.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UIHelper.CustomTextField(
              controller: emailController,
              hintText: 'Email',
              icon: Icons.email,
            ),
            const SizedBox(height: 16.0),
            UIHelper.CustomTextField(
              controller: passwordController,
              hintText: 'Password',
              icon: Icons.lock,
              obscureText: true,
            ),
            const SizedBox(height: 16.0),
            UIHelper.CustomButton(() {
              signUp(
                context,
                emailController.text.trim(),
                passwordController.text.trim(),
              );
            }, 'Sign Up'),
          ],
        ),
      ),
    );
  }
}
