import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for monthly reports
    final List<Map<String, dynamic>> reports = [
      {'month': 'May 2026', 'waste': '12 kg', 'points': '450'},
      {'month': 'April 2026', 'waste': '18 kg', 'points': '600'},
      {'month': 'March 2026', 'waste': '9 kg', 'points': '300'},
      {'month': 'February 2026', 'waste': '15 kg', 'points': '550'},
      {'month': 'January 2026', 'waste': '22 kg', 'points': '800'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Monthly Reports', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final report = reports[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(LineIcons.pdfFile, color: Color(0xFF1B5E20), size: 30),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(report['month'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(
                          'Total Waste: ${report['waste']} • Points: ${report['points']}',
                          style: const TextStyle(color: Colors.grey, fontSize: 13)
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(LineIcons.download, color: Colors.blue),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Downloading ${report['month']} Report...'),
                        backgroundColor: const Color(0xFF1B5E20),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}