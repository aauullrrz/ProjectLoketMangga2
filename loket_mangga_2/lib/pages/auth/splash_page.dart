import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // auto ke login
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/login');
    });

    return Scaffold(
      body: LoketBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/loket_mangga2.png', height: 90),
              const SizedBox(height: 24),
              Image.asset('assets/images/logo.png', height: 140),
            ],
          ),
        ),
      ),
    );
  }
}
