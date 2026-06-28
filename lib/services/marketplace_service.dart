import 'package:flutter/material.dart'; // Yeh import add kiya error khatam karne ke liye
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class MarketplaceService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<bool> createListing(String type, String qty, String price, String imageUrl) async {
    try {
      await _firestore.collection('waste_listings').add({
        'sellerId': FirebaseAuth.instance.currentUser?.uid,
        'wasteType': type,
        'quantity': qty,
        'price': price,
        'imageUrl': imageUrl,
        'status': 'available',
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      debugPrint(e.toString()); // Ab yeh line perfectly chalegi
      return false;
    }
  }
  // Recycler ke liye buy karne ka function
  Future<bool> purchaseListing(String listingId, String sellerId) async {
    try {
      String? buyerId = FirebaseAuth.instance.currentUser?.uid;
      if (buyerId == null) return false;

      // 1. Transaction use karte hain taake concurrency ka masla na ho
      await _firestore.runTransaction((transaction) async {
        DocumentReference listingRef = _firestore.collection('waste_listings').doc(listingId);
        DocumentSnapshot listingSnapshot = await transaction.get(listingRef);

        if (listingSnapshot.exists && listingSnapshot['status'] == 'available') {
          // Status ko sold kar dein
          transaction.update(listingRef, {'status': 'sold'});

          // Purchases table mein record save karein
          DocumentReference purchaseRef = _firestore.collection('purchases').doc();
          transaction.set(purchaseRef, {
            'listingId': listingId,
            'sellerId': sellerId,
            'buyerId': buyerId,
            'purchasedAt': FieldValue.serverTimestamp(),
            'paymentStatus': 'pending', // default state
          });
        }
      });
      return true;
    } catch (e) {
      debugPrint("Purchase Error: $e");
      return false;
    }
  }
}