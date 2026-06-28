import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';
import 'package:lottie/lottie.dart'; // Added Lottie

class AiScannerScreen extends StatefulWidget {
  const AiScannerScreen({super.key});

  @override
  State<AiScannerScreen> createState() => _AiScannerScreenState();
}

class _AiScannerScreenState extends State<AiScannerScreen> with SingleTickerProviderStateMixin {
  bool _isScanning = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startScan() async {
    setState(() {
      _isScanning = true;
    });

    // Mock processing delay (3 seconds)
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() {
        _isScanning = false;
      });
      _showResultSheet();
    }
  }

  void _showResultSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(LineIcons.checkCircle, color: Colors.green, size: 70),
            const SizedBox(height: 15),
            const Text('Scan Successful!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Detection Details
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
              child: const Row(
                children: [
                  Icon(LineIcons.water, color: Colors.blue, size: 40),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Plastic Water Bottle', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('100% Recyclable', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),
            // Reward Points
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.amber[100],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.amber, width: 2),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LineIcons.trophy, color: Colors.orange),
                  SizedBox(width: 10),
                  Text('+15 Reward Points', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Item added to your virtual bin!'), backgroundColor: Colors.green),
                  );
                },
                child: const Text('Add to Virtual Bin', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('AI Waste Scanner', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.flash_off), onPressed: () {}),
        ],
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Simulated Camera View (Background)
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[900],
              image: const DecorationImage(
                image: AssetImage('assets/images/logo.png'), // Placeholder for camera view
                fit: BoxFit.cover,
                opacity: 0.2,
              ),
            ),
          ),

          // Scanner Frame
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              border: Border.all(color: _isScanning ? Colors.greenAccent : Colors.white54, width: 3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: _isScanning
                ? AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return Stack(
                  children: [
                    Positioned(
                      top: _animationController.value * 270,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          boxShadow: [BoxShadow(color: Colors.greenAccent.withValues(alpha: 0.8), blurRadius: 10, spreadRadius: 2)],
                        ),
                      ),
                    ),
                  ],
                );
              },
            )
                : const Center(
              child: Icon(LineIcons.camera, color: Colors.white54, size: 60),
            ),
          ),

          // Scanning Text Overlay
          if (_isScanning)
            const Positioned(
              bottom: 150,
              child: Text(
                'Analyzing Waste...',
                style: TextStyle(color: Colors.greenAccent, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ),
            ),

          // Capture Button
          Positioned(
            bottom: 40,
            child: GestureDetector(
              onTap: _isScanning ? null : _startScan,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: _isScanning ? Colors.white : const Color(0xFF1B5E20),
                      shape: BoxShape.circle,
                    ),
                    child: _isScanning
                        ? Lottie.asset( // Replaced CircularProgressIndicator with Lottie
                      'assets/animations/loading.json',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    )
                        : const Icon(LineIcons.expand, color: Colors.white, size: 35),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}