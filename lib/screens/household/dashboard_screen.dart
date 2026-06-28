import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import '../../services/auth_service.dart';
import '/auth/login_screen.dart';

class HouseholdDashboard extends StatelessWidget {
  const HouseholdDashboard({super.key});

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(LineIcons.leaf, color: Color(0xFF1B5E20), size: 30),
              SizedBox(width: 10),
              Text('PakSaafPakistan', style: TextStyle(color: Color(0xFF1B5E20), fontWeight: FontWeight.bold, fontSize: 20)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
                child: const Text('Version 1.0.0', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(height: 15),
              const Text(
                'Our Motive',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B5E20)),
              ),
              const SizedBox(height: 5),
              const Text(
                'To make Pakistan cleaner and greener through smart, AI-driven waste management and recycling systems.',
                style: TextStyle(color: Colors.black87),
              ),
              const SizedBox(height: 20),
              const Text(
                'Developed By',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B5E20)),
              ),
              const SizedBox(height: 5),
              const Text('• Asma Maqbool\n• Faiza Sagheer', style: TextStyle(color: Colors.black87, fontSize: 15, height: 1.5)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close', style: TextStyle(color: Color(0xFF1B5E20), fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('PakSaafPakistan', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(LineIcons.bell), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1B5E20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(LineIcons.user, size: 35, color: Color(0xFF1B5E20)),
                  ),
                  SizedBox(height: 10),
                  Text('Ahmad Ali', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('ahmad@example.com', style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(LineIcons.userEdit, color: Color(0xFF1B5E20)),
              title: const Text('Edit Profile'),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: const Icon(LineIcons.trophy, color: Color(0xFF1B5E20)),
              title: const Text('Leaderboard & Rewards'),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: const Icon(LineIcons.history, color: Color(0xFF1B5E20)),
              title: const Text('Pickup History'),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: const Icon(LineIcons.questionCircle, color: Color(0xFF1B5E20)),
              title: const Text('Help & Support'),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: const Icon(LineIcons.infoCircle, color: Color(0xFF1B5E20)),
              title: const Text('About App'),
              onTap: () {
                Get.back();
                _showAboutDialog(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(LineIcons.alternateSignOut, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onTap: () async {
                await AuthService().logOut();
                Get.offAll(() => const LoginScreen()); // Error removed here
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Welcome back,', style: TextStyle(fontSize: 16, color: Colors.grey)),
            const Text('Ahmad Ali', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Green Points', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Icon(LineIcons.leaf, color: Colors.greenAccent, size: 40),
                      SizedBox(width: 10),
                      Text('1,250', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                    child: const Text('Level: Eco-Warrior', style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text('Recent Activities', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildActivityTile('Plastic Bottles Scanned', '+15 Points', '2 hours ago', LineIcons.water, Colors.blue),
            _buildActivityTile('Scheduled Pickup', 'Pending', 'Yesterday', LineIcons.truck, Colors.orange),
            _buildActivityTile('Earned Monthly Reward', '+100 Points', 'May 01, 2026', LineIcons.trophy, Colors.amber),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTile(String title, String subtitle, String time, IconData icon, Color iconColor) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.1), shape: BoxShape.circle),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        trailing: Text(subtitle, style: TextStyle(color: subtitle.contains('+') ? Colors.green : Colors.orange, fontWeight: FontWeight.bold)),
      ),
    );
  }
}