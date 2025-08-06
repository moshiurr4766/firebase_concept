import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_project/page/home.dart';
import 'package:firebase_project/page/homePhone.dart';
import 'package:firebase_project/user_auth/CheckUser.dart';
import 'package:firebase_project/user_auth/forgotpass.dart';
import 'package:firebase_project/user_auth/login.dart';

import 'package:firebase_project/user_auth/phone/phoneauth.dart';
import 'package:firebase_project/user_auth/signup.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomeScreen(),
        '/': (context) => const Checkuser(),
        '/forgotPassword': (context) => const ForgotPassword(),
        '/phoneAuth': (context) => const PhoneLoginScreen(),
        '/homePhone': (context) => const HomePhone(),

      },
    );
  }
}
