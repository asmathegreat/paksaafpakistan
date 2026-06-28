import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? uid = FirebaseAuth.instance.currentUser?.uid;

  Future<bool> schedulePickup(String address, String wasteType, DateTime date) async {
    try {
      await _firestore.collection('pickups').add({
        'producerId': uid,
        'address': address,
        'wasteType': wasteType,
        'date': date.toIso8601String(),
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }
  // Producer ke apni bookings dekhne ke liye
  Stream<QuerySnapshot> getMyPickups() {
    return _firestore
        .collection('pickups')
        .where('producerId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}