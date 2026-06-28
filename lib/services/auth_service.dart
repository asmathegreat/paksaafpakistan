import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Single shared instance — avoids unnamed constructor error
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  User? get currentUser => _auth.currentUser;

  Future<User?> signUp(String email, String password, String name, String role) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await _firestore.collection('users').doc(result.user!.uid).set({
        'name': name,
        'email': email,
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return result.user;
    } catch (e) {
      debugPrint("SignUp Error: $e");
      rethrow;
    }
  }

  Future<User?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      debugPrint("Login Error: $e");
      rethrow;
    }
  }

  Future<User?> signInWithGoogle(String role) async {
    try {
      // YAHAN APNA COPY KIYA HUA WEB CLIENT ID PASTE KAREIN
      final GoogleSignIn googleSignIn = GoogleSignIn(
        serverClientId: '366229720126-0uq67qfqj2k5cipioudode68a1s7s3bd.apps.googleusercontent.com',
      );

      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      final uid = userCredential.user!.uid;
      DocumentSnapshot doc =
      await _firestore.collection('users').doc(uid).get();

      if (!doc.exists) {
        await _firestore.collection('users').doc(uid).set({
          'name': googleUser.displayName ?? 'Google User',
          'email': googleUser.email,
          'role': role,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return userCredential.user;
    } catch (e) {
      debugPrint("Google Sign-In Error: $e");
      rethrow;
    }
  }

  Future<String?> getUserRole(String uid) async {
    try {
      DocumentSnapshot doc =
      await _firestore.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return (doc.data() as Map<String, dynamic>)['role'];
      }
      return null;
    } catch (e) {
      debugPrint("Role Fetch Error: $e");
      return null;
    }
  }

  Future<void> logOut() async {
    await _googleSignIn.signOut();  // use shared instance here too
    await _auth.signOut();
  }
}