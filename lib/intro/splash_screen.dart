import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'onboarding_screen.dart'; // Yahan Onboarding import karein

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 3 second wait, phir Onboarding par jayein
    Timer(const Duration(seconds: 3), () {
      Get.offAll(() => const OnboardingScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/logo.png', // Apna logo image yahan lagayein
          width: 150,
        ),
      ),
    );
  }
}