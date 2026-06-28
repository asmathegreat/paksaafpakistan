import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SuccessStoriesFeed extends StatelessWidget {
  const SuccessStoriesFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recycling Success Stories"),
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // Sirf wahi stories jo Admin ne approve ki hain
        stream: FirebaseFirestore.instance
            .collection('success_stories')
            .where('status', isEqualTo: 'approved')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No stories yet. Be the first to share!"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var story = snapshot.data!.docs[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Story Image
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                      child: Image.network(
                        story['mediaUrl'],
                        height: 250,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Story Description
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        story['description'],
                        style: const TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}