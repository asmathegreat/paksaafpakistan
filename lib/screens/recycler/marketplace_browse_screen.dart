import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../services/marketplace_service.dart';

class MarketplaceBrowseScreen extends StatelessWidget {
  const MarketplaceBrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Waste Marketplace"),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('waste_listings')
            .where('status', isEqualTo: 'available')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          var docs = snapshot.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No items available for sale!"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var docId = docs[index].id;
              var data = docs[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(data['wasteType'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Price: Rs. ${data['price']} | Qty: ${data['quantity']}kg"),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20)),
                    onPressed: () async {
                      // Purchase function call
                      bool success = await MarketplaceService().purchaseListing(docId, data['sellerId']);
                      if (success) {
                        Get.snackbar('Success', 'Item purchased successfully!', backgroundColor: Colors.green, colorText: Colors.white);
                      } else {
                        Get.snackbar('Error', 'Failed to purchase or already sold.', backgroundColor: Colors.red, colorText: Colors.white);
                      }
                    },
                    child: const Text("Buy", style: TextStyle(color: Colors.white)),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}