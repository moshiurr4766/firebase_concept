import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/user_auth/phone/otpscreen.dart';
import 'package:firebase_project/user_auth/uihelper.dart';
import 'package:flutter/material.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoading = false;

  Future<void> _verifyPhoneNumber() async {
    if (_phoneController.text.isEmpty) {
      UIHelper.CustomAlertBox(context, "Enter Phone Number");
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: _phoneController.text.trim(),
        verificationCompleted: (PhoneAuthCredential credential) {
          setState(() => _isLoading = false);
        },
        verificationFailed: (FirebaseAuthException e) {
          setState(() => _isLoading = false);
          UIHelper.CustomAlertBox(context, e.message ?? "Verification failed");
        },
        codeSent: (String verificationId, int? resendToken) {
          setState(() => _isLoading = false);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Otpscreen(verificationId: verificationId),
            ),
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          setState(() => _isLoading = false);
        },
      );
    } catch (e) {
      setState(() => _isLoading = false);
      // ignore: use_build_context_synchronously
      UIHelper.CustomAlertBox(context, "Something went wrong");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phone Login'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            UIHelper.CustomTextField(
              controller: _phoneController,
              hintText: 'Enter your phone number',
              icon: Icons.phone,
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : UIHelper.CustomButton(
                    _verifyPhoneNumber,
                    'Verify Phone Number',
                  ),
          ],
        ),
      ),
    );
  }
}
