import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/user_auth/uihelper.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();
  Future<void> resetPassword(String email) async {
    if (email.isEmpty) {
      UIHelper.CustomAlertBox(context, "Please enter your email");
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      // ignore: use_build_context_synchronously
      UIHelper.CustomAlertBox(context, "Password reset link sent to your email.");
    } on FirebaseAuthException catch(e) {
      // ignore: use_build_context_synchronously
      UIHelper.CustomAlertBox(context, e.code.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot Password'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Enter your email to reset your password',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              UIHelper.CustomTextField(
                controller: emailController,
                hintText: 'Email',
                icon: Icons.email,
              ),
              const SizedBox(height: 20),
              UIHelper.CustomButton(() {
                resetPassword(emailController.text.trim());
                UIHelper.CustomAlertBox(context, "Password reset link sent to your email.");
              }, 'Reset Password'),
            ],
          ),
        ),
      ),
    );
  }
}