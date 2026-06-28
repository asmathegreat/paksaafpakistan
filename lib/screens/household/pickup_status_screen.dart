import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/booking_service.dart';

class PickupStatusScreen extends StatelessWidget {
  const PickupStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pickup Status")),
      body: StreamBuilder<QuerySnapshot>(
        stream: BookingService().getMyPickups(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          var docs = snapshot.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No bookings yet!"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var data = docs[index].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text("Waste: ${data['wasteType']}"),
                  subtitle: Text("Status: ${data['status'].toString().toUpperCase()}"),
                  trailing: Icon(
                    data['status'] == 'completed' ? Icons.check_circle : Icons.schedule,
                    color: data['status'] == 'completed' ? Colors.green : Colors.orange,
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