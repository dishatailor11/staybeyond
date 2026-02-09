import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stay_beyond/screens/home_screen.dart';
import 'package:stay_beyond/screens/login_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _loading = true;
  User? _user;

  @override
  void initState() {
    super.initState();
    _checkUser();
  }

  Future<void> _checkUser() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // Reload user to get latest emailVerified status
      await user.reload();
    }

    setState(() {
      _user = FirebaseAuth.instance.currentUser;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // User not logged in
    if (_user == null) {
      return const LoginScreen();
    }

    // User logged in but email not verified
    if (!_user!.emailVerified) {
      return const LoginScreen(); // OR create a "VerifyEmailScreen"
    }

    // User logged in and verified
    return const HomeScreen();
  }
}
