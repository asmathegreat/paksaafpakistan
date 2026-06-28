import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';

// Screens import
import 'ai_scanner_screen.dart';
import 'recycling_tips_screen.dart';
import 'schedule_pickup_screen.dart';
import 'marketplace_screen.dart';
import 'dashboard_screen.dart';
import 'reports_screen.dart';
import 'profile_screen.dart';

class HouseholdHomeScreen extends StatefulWidget {
  const HouseholdHomeScreen({super.key});

  @override
  State<HouseholdHomeScreen> createState() => _HouseholdHomeScreenState();
}

class _HouseholdHomeScreenState extends State<HouseholdHomeScreen> {
  int _selectedIndex = 0;

  // Bottom Nav items change karne ka function
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // IndexedStack ki madad se hum navigation bar ko hamesha bottom par rakhte hain
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          // 0: Home Tab (Isme hum _onItemTapped pass kar rahe hain taake cards se tab change ho sake)
          _HomeDashboardContent(onTabChange: _onItemTapped),
          // 1: Scan Tab
          const AiScannerScreen(),
          // 2: Pickup Tab
          const SchedulePickupScreen(),
          // 3: Market Tab
          const CreateListingScreen(),
          // 4: Profile Tab
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF1B5E20),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 10,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(LineIcons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(LineIcons.expand), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(LineIcons.truck), label: 'Pickup'),
          BottomNavigationBarItem(icon: Icon(LineIcons.shoppingCart), label: 'Market'),
          BottomNavigationBarItem(icon: Icon(LineIcons.user), label: 'Profile'),
        ],
      ),
      // Camera Button sirf Home Tab par dikhega
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () => _onItemTapped(1), // Takes to Scanner Tab
        child: const Icon(LineIcons.camera, color: Colors.white),
      )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

// -----------------------------------------------------------------
// Yeh class sirf Home Tab ka content hai
// -----------------------------------------------------------------
class _HomeDashboardContent extends StatelessWidget {
  final Function(int) onTabChange;

  const _HomeDashboardContent({required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        elevation: 0,
        // ATTENTION GRABBING TITLE
        title: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(LineIcons.leaf, color: Colors.lightGreenAccent, size: 32),
            const SizedBox(width: 8),
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 1.2),
                children: [
                  TextSpan(text: 'Pak', style: TextStyle(color: Colors.white)),
                  TextSpan(text: 'Saaf', style: TextStyle(color: Colors.lightGreenAccent)),
                  TextSpan(text: 'Pakistan', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
        centerTitle: true,
        leading: const Icon(Icons.menu, color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reward Points Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.amber, Colors.orangeAccent]),
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Reward Points', style: TextStyle(color: Colors.white, fontSize: 16)),
                      Text('1,250', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Icon(LineIcons.trophy, color: Colors.white, size: 50),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Quick Actions
            const Row(children: [Icon(LineIcons.leaf, color: Colors.green), SizedBox(width: 8), Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildActionCard('AI Waste Detection', 'Scan & Identify', LineIcons.expand, const Color(0xFFE3F2FD), Colors.blue, () => onTabChange(1))),
                const SizedBox(width: 10),
                Expanded(child: _buildActionCard('Recycling Tips', 'Learn & Reuse', LineIcons.lightbulb, const Color(0xFFFFFDE7), Colors.orange, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RecyclingTipsScreen())))),
              ],
            ),
            const SizedBox(height: 25),

            // Services
            const Row(children: [Icon(Icons.recycling, color: Colors.green), SizedBox(width: 8), Text('Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            _buildListTile('Schedule pickup', 'Book waste collection', LineIcons.calendar, const Color(0xFFE8F5E9), true, () => onTabChange(2)),
            const SizedBox(height: 10),
            _buildListTile('Waste Marketplace', 'Sell recyclable to kabaris', LineIcons.shoppingCart, const Color(0xFFF3E5F5), false, () => onTabChange(3)),
            const SizedBox(height: 25),

            // Analytics
            const Row(children: [Icon(LineIcons.barChart, color: Colors.green), SizedBox(width: 8), Text('Analytics & Admin', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildActionCard('Dashboard', 'View Stats', LineIcons.desktop, const Color(0xFFE8EAF6), Colors.indigo, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HouseholdDashboard())))),
                const SizedBox(width: 10),
                Expanded(child: _buildActionCard('Reports', 'Monthly Data', LineIcons.pieChart, const Color(0xFFE0F2F1), Colors.teal, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen())))),
              ],
            ),
            const SizedBox(height: 20),

            // Impact Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFF1B5E20), borderRadius: BorderRadius.circular(12)),
              child: const Center(child: Text('Your Impact This Month: 12kg Saved!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))),
            ),
            const SizedBox(height: 80), // Bottom padding for scrolling
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(String title, String subtitle, IconData icon, Color bgColor, Color textColor, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: textColor, size: 32),
            const SizedBox(height: 12),
            Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(String title, String subtitle, IconData icon, Color bgColor, bool isPopular, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Colors.black87),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.black54)),
          trailing: isPopular
              ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)),
            child: const Text('Popular', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          )
              : const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ),
      ),
    );
  }
}