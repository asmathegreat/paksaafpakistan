import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import 'household/schedule_pickup_screen.dart';
import 'household/Notesing_screen.dart';
import 'recycler/marketplace_browse_screen.dart';
import 'household/success_stories_feed.dart';
import 'household/share_story_screen.dart';
import '/auth/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userRole = "";
  bool _isLoading = true;
  String _errorMessage = "";

  @override
  void initState() {
    super.initState();
    _loadUserRole();
  }

  Future<void> _loadUserRole() async {
    try {
      var user = AuthService().currentUser;

      if (user == null) {
        Get.offAll(() => const LoginScreen());
        return;
      }

      String? uid = user.uid;
      String? role = await AuthService().getUserRole(uid);

      if (role != null && role.isNotEmpty) {
        setState(() {
          _userRole = role;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = "Role not found in database for this user.";
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = "Error loading profile: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_userRole.isEmpty ? "Loading Profile..." : "Welcome $_userRole"),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF1B5E20),
        ),
      );
    }

    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            _errorMessage,
            style: const TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    String currentRole = _userRole.toLowerCase().trim();

    if (currentRole == "producer" || currentRole == "household") {
      return _buildProducerButtons();
    } else if (currentRole == "recycler") {
      return _buildRecyclerButtons();
    } else {
      return Center(
        child: Text(
          "Role pattern mismatch. Found: '$_userRole'.",
          style: const TextStyle(fontSize: 16, color: Colors.black),
        ),
      );
    }
  }

  Widget _buildProducerButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 250,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20)),
            onPressed: () => Get.to(() => const SchedulePickupScreen()),
            child: const Text("Schedule Pickup", style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: 250,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20)),
            onPressed: () => Get.to(() => const NotesingScreen()),
            child: const Text("Sell Waste (Create Listing)", style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: 250,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[800]),
            onPressed: () => Get.to(() => const SuccessStoriesFeed()),
            child: const Text("View Success Stories", style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: 250,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[800]),
            onPressed: () => Get.to(() => const ShareStoryScreen()),
            child: const Text("Share My Story", style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _buildRecyclerButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 250,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20)),
            onPressed: () => Get.to(() => const MarketplaceBrowseScreen()),
            child: const Text("Browse Waste Marketplace", style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: 250,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[800]),
            onPressed: () => Get.to(() => const SuccessStoriesFeed()),
            child: const Text("View Success Stories", style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}