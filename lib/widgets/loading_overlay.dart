import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:lottie/lottie.dart';
import '../../services/auth_service.dart';
import '../screens/household/household_home.dart';
import '../screens/recycler/recycler_home.dart';

// Universal Loading Dialog
class LoadingHelper {
  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Lottie.asset('assets/animations/loading.json', width: 100, height: 100),
        ),
      ),
    );
  }
  static void hideLoading(BuildContext context) => Navigator.of(context).pop();
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isPasswordVisible = false;
  String _selectedRole = 'Household';

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _signup() async {
    if (_emailController.text.trim().isEmpty || _passwordController.text.trim().isEmpty || _nameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please fill all fields', backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    LoadingHelper.showLoading(context);

    try {
      final user = await AuthService().signUp(
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _nameController.text.trim(),
        _selectedRole,
      );

      if (mounted) LoadingHelper.hideLoading(context);

      if (user != null) {
        if (_selectedRole == 'Recycler') {
          Get.offAll(() => const RecyclerHomeScreen());
        } else {
          Get.offAll(() => const HouseholdHomeScreen());
        }
      } else {
        Get.snackbar('Error', 'Signup failed. Please try again.', backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      if (mounted) LoadingHelper.hideLoading(context);
      debugPrint("Signup Catch Error: $e");
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Get.back())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Create Account', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
            const SizedBox(height: 10),
            const Text('Join us to make Pakistan cleaner and greener', style: TextStyle(color: Colors.grey, fontSize: 16)),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(child: RadioListTile<String>(title: const Text('Household'), value: 'Household', groupValue: _selectedRole, activeColor: const Color(0xFF1B5E20), contentPadding: EdgeInsets.zero, onChanged: (v) => setState(() => _selectedRole = v!))),
                Expanded(child: RadioListTile<String>(title: const Text('Recycler'), value: 'Recycler', groupValue: _selectedRole, activeColor: const Color(0xFF1B5E20), contentPadding: EdgeInsets.zero, onChanged: (v) => setState(() => _selectedRole = v!))),
              ],
            ),
            const SizedBox(height: 20),
            TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(LineIcons.user, color: Color(0xFF1B5E20)), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderSide: BorderSide.none))),
            const SizedBox(height: 20),
            TextFormField(controller: _emailController, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(LineIcons.envelope, color: Color(0xFF1B5E20)), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderSide: BorderSide.none))),
            const SizedBox(height: 20),
            TextFormField(controller: _passwordController, obscureText: !_isPasswordVisible, decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(LineIcons.lock, color: Color(0xFF1B5E20)), suffixIcon: IconButton(icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible)), filled: true, fillColor: const Color(0xFFF5F5F5), border: const OutlineInputBorder(borderSide: BorderSide.none))),
            const SizedBox(height: 40),
            SizedBox(
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: _signup,
                child: const Text('Sign Up', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}