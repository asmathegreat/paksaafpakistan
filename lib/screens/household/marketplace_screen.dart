import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/marketplace_service.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  final _typeController = TextEditingController();
  final _qtyController = TextEditingController();
  final _priceController = TextEditingController();
  bool _isLoading = false;

  void _submitListing() async {
    setState(() => _isLoading = true);

    // Yahan filhal dummy URL dal rahe hain, baad mein image picker add karenge
    bool success = await MarketplaceService().createListing(
        _typeController.text, _qtyController.text, _priceController.text,'dummy_url'
    );

    setState(() => _isLoading = false);
    if (success) {
      Get.back();
      Get.snackbar('Success', 'Listing Published!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Listing")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _typeController, decoration: const InputDecoration(labelText: 'Waste Type')),
            TextField(controller: _qtyController, decoration: const InputDecoration(labelText: 'Quantity (kg)')),
            TextField(controller: _priceController, decoration: const InputDecoration(labelText: 'Expected Price')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _submitListing,
              child: _isLoading ? const CircularProgressIndicator() : const Text("Publish Listing"),
            )
          ],
        ),
      ),
    );
  }
}