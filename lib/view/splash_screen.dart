import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:project/view/login.dart';
import 'package:project/view/welcome.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void navigate(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () async {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (context) {
        return const Welcome();
      }));
    });
  }

  @override
  Widget build(BuildContext context) {
    navigate(context);
    return Scaffold(
      body: Center(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft, // Start from the left
              end: Alignment.centerRight, // End at the right
              colors: [
                Color.fromRGBO(6, 40, 30, 1),
                Color.fromRGBO(12, 81, 61, 1),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/Nysa.jpg',
                    height: 150,
                    width: 150,
                  ),
                ),
                const SizedBox(height: 16), // Space between logo and text
              ],
            ),
          ),
        ),
      ),
    );
  }
}
