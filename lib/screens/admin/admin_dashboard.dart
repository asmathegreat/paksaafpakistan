// lib/screens/admin/admin_dashboard.dart

import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        leading: const Icon(Icons.menu),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.deepPurple, borderRadius: BorderRadius.circular(15)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Total System Users', style: TextStyle(color: Colors.white, fontSize: 16)),
                    Text('12,450', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold))
                  ]),
                  Icon(LineIcons.users, size: 50, color: Colors.white)
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Row(children: [Icon(LineIcons.cog, color: Colors.green), SizedBox(width: 8), Text('Management', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildActionCard('AI Model Status', 'Accuracy: 94%', LineIcons.brain, const Color(0xFFE8F5E9), Colors.green),
                const SizedBox(width: 10),
                _buildActionCard('User Reports', 'Review Flags', LineIcons.flag, const Color(0xFFFFEBEE), Colors.red),
              ],
            ),
            const SizedBox(height: 20),
            const Row(children: [Icon(LineIcons.pieChart, color: Colors.green), SizedBox(width: 8), Text('Analytics & Admin', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            _buildServiceTile('System Dashboard', 'Overall stats', LineIcons.desktop, const Color(0xFFE3F2FD), false),
            const SizedBox(height: 10),
            _buildServiceTile('Market Approvals', 'Pending Listings', LineIcons.checkCircle, const Color(0xFFFFF3E0), true),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(15)),
              child: const Text('Generate Monthly Report', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(String title, String subtitle, IconData icon, Color bgColor, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15)),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 30, color: Colors.black87),
              const SizedBox(height: 10),
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey))
            ]
        ),
      ),
    );
  }

  Widget _buildServiceTile(String title, String subtitle, IconData icon, Color bgColor, bool requiresAction) {
    return Container(
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: requiresAction ? Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(20)), child: const Text('Action Req', style: TextStyle(color: Colors.white, fontSize: 10))) : null,
      ),
    );
  }
}