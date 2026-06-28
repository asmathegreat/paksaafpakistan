import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StoryService {
  Future<bool> shareStory(File file, String description) async {
    try {
      // 1. Storage mein media upload karein
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference ref = FirebaseStorage.instance.ref().child('stories/$fileName');
      await ref.putFile(file);
      String url = await ref.getDownloadURL();

      // 2. Firestore mein record banayein
      await FirebaseFirestore.instance.collection('success_stories').add({
        'producerId': FirebaseAuth.instance.currentUser?.uid,
        'mediaUrl': url,
        'description': description,
        'status': 'pending', // Admin approval ke liye
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }
}