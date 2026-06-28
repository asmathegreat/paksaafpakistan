import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:lottie/lottie.dart';
import '../screens/household/household_home.dart';
import '../screens/recycler/recycler_home.dart';
import '../../services/auth_service.dart';
import 'signup_screen.dart';

class LoadingHelper {
  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Lottie.asset('assets/animations/loading.json', width: 100, height: 100),
        ),
      ),
    );
  }
  static void hideLoading(BuildContext context) => Navigator.of(context).pop();
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordVisible = false;
  String _selectedRole = 'Household'; // Default toggle value
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _login() async {
    if (_emailController.text.trim().isEmpty || _passwordController.text.trim().isEmpty) return;

    LoadingHelper.showLoading(context);
    try {
      final user = await AuthService().login(_emailController.text.trim(), _passwordController.text.trim());
      if (mounted) LoadingHelper.hideLoading(context);

      if (user != null) {
        // DATABASE SE AUTO-DETECT ROLE:
        String? dbRole = await AuthService().getUserRole(user.uid);
        _navigateBasedOnRole(dbRole ?? _selectedRole);
      }
    } catch (e) {
      if (mounted) LoadingHelper.hideLoading(context);
      Get.snackbar('Error', 'Invalid email or password', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void _googleSignIn() async {
    LoadingHelper.showLoading(context);
    try {
      // Naye user ke liye toggle wala role pass karein
      final user = await AuthService().signInWithGoogle(_selectedRole);
      if (mounted) LoadingHelper.hideLoading(context);

      if (user != null) {
        // Agar purana user hai to DB wala role auto-detect hoga
        String? dbRole = await AuthService().getUserRole(user.uid);
        _navigateBasedOnRole(dbRole ?? _selectedRole);
      }
    } catch (e) {
      if (mounted) LoadingHelper.hideLoading(context);
      Get.snackbar('Google Login Failed', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void _navigateBasedOnRole(String role) {
    if (role == 'Admin') {
      // Get.offAll(() => const AdminHomeScreen());
    } else if (role == 'Recycler') {
      Get.offAll(() => const RecyclerHomeScreen());
    } else {
      Get.offAll(() => const HouseholdHomeScreen());
    }
  }

  // Khobsurat Custom Toggle Button
  Widget _buildRoleToggle() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: ['Household', 'Recycler', 'Admin'].map((role) {
          bool isSelected = _selectedRole == role;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedRole = role),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF1B5E20) : Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: isSelected
                      ? [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2))]
                      : [],
                ),
                child: Text(
                  role,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Center(child: Icon(LineIcons.leaf, size: 80, color: Color(0xFF1B5E20))),
                const SizedBox(height: 20),
                const Text('Welcome Back', textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                const SizedBox(height: 30),

                // Toggle Button Yahan Call Hua Hai
                _buildRoleToggle(),
                const SizedBox(height: 30),

                TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(LineIcons.envelope, color: Color(0xFF1B5E20)), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderSide: BorderSide.none))),
                const SizedBox(height: 20),
                TextFormField(controller: _passwordController, obscureText: !_isPasswordVisible, decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(LineIcons.lock, color: Color(0xFF1B5E20)), suffixIcon: IconButton(icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible)), filled: true, fillColor: const Color(0xFFF5F5F5), border: const OutlineInputBorder(borderSide: BorderSide.none))),
                const SizedBox(height: 30),

                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    onPressed: _login,
                    child: const Text('Sign In', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 20),

                const Row(
                  children: [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text("OR", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                const SizedBox(height: 20),

                SizedBox(
                  height: 55,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF1B5E20)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                    ),
                    icon: const Icon(LineIcons.googleLogo, size: 30, color: Colors.red),
                    label: const Text('Sign in with Google', style: TextStyle(fontSize: 16, color: Color(0xFF1B5E20), fontWeight: FontWeight.bold)),
                    onPressed: _googleSignIn,
                  ),
                ),
                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    // Navigate to Signup without passing parameters
                    Get.to(() => const SignupScreen());
                  },
                  child: const Text(
                    "Don't have an account? Sign Up",
                    style: TextStyle(color: Color(0xFF1B5E20), fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}