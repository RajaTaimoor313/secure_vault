import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(
    const SecureVaultApp(),
  );
}

class SecureVaultApp
    extends StatelessWidget {
  const SecureVaultApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,
      home: const SplashScreen(),
    );
  }
}