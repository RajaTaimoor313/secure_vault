import 'package:flutter/material.dart';

import '../services/auth_service.dart';

import 'create_master_password_screen.dart';
import 'login_screen.dart';

class SplashScreen
    extends StatefulWidget {

  const SplashScreen({
    super.key,
  });

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    checkMasterPassword();
  }

  Future<void>
      checkMasterPassword() async {

    final exists =
        await AuthService()
            .masterPasswordExists();

    if (!mounted) return;

    if (exists) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginScreen(),
        ),
      );

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const CreateMasterPasswordScreen(),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return const Scaffold(
      body: Center(
        child:
            CircularProgressIndicator(),
      ),
    );
  }
}