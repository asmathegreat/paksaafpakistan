import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/login_screen.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('select_lang'.tr, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Get.updateLocale(const Locale('en', 'US'));
                Get.offAll(() => const LoginScreen());
              },
              child: const Text('English'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Get.updateLocale(const Locale('ur', 'PK'));
                Get.offAll(() => const LoginScreen());
              },
              child: const Text('اردو'),
            ),
          ],
        ),
      ),
    );
  }
}