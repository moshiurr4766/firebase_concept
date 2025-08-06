import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/user_auth/uihelper.dart';
import 'package:flutter/material.dart';

class Otpscreen extends StatefulWidget {
  final String verificationId;

  const Otpscreen({super.key, required this.verificationId});

  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  final TextEditingController opt = TextEditingController();
  bool _isVerifying = false;

  Future<void> _verifyOtp() async {
    if (opt.text.isEmpty) {
      UIHelper.CustomAlertBox(context, "Enter OTP");
      return;
    }

    setState(() => _isVerifying = true);

    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: opt.text.trim(),
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      
      if (!mounted) return;
      Navigator.pushNamed(context, '/homephone');
    } catch (e) {
      if (!mounted) return;
      UIHelper.CustomAlertBox(context, "Invalid OTP");
    } finally {
      setState(() => _isVerifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OTP Verification'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            UIHelper.CustomTextField(
              controller: opt,
              hintText: 'Enter the OTP sent to your phone',
              icon: Icons.lock,
            ),
            const SizedBox(height: 20),
            _isVerifying
                ? const CircularProgressIndicator()
                : UIHelper.CustomButton(
                    _verifyOtp,
                    'Verify OTP',
                  ),
          ],
        ),
      ),
    );
  }
}
