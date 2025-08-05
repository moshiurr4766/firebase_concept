import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/user_auth/uihelper.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> login(
    BuildContext context,
    String email,
    String password,
  ) async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      return UIHelper.CustomAlertBox(context, "Please enter Required fields");
    } else {
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        // ignore: use_build_context_synchronously
        Navigator.pushReplacementNamed(context, '/home');
      } on FirebaseAuthException catch (e) {

        // ignore: use_build_context_synchronously
        return UIHelper.CustomAlertBox(context, e.code.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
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
            const SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/forgotPassword');
                  },
                  style: TextButton.styleFrom(foregroundColor: Colors.blue),
                  child: const Text('Forgot Password?'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Login button
            UIHelper.CustomButton(() {
              login(context,emailController.text.trim(), passwordController.text.trim());
            }, 'Login'),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Don\'t have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/signup');
                  },
                  style: TextButton.styleFrom(foregroundColor: Colors.blue),
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
