
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class UsersService {

  UsersService._();

  static final UsersService instance = UsersService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

 
  User? get currentUser => _auth.currentUser;

  Future<UserCredential> createAccount({
  required String name,
  required String email,
  required String password,
}) async {
  final credential = await _auth.createUserWithEmailAndPassword(
    email: email.trim(),
    password: password,
  );

  final user = credential.user;

  if (user == null) {
    throw Exception('User account could not be created.');
  }

  // Save username in Firebase Authentication
  await user.updateDisplayName(name.trim());
  await user.reload();

  // Get updated user
  final updatedUser = FirebaseAuth.instance.currentUser!;

  // Save user data in Firestore
  await _firestore.collection('users').doc(updatedUser.uid).set({
    'uid': updatedUser.uid,
    'username': name.trim(),
    'email': updatedUser.email,
  });

  // Save FCM Token
  try {
    await saveFCMToken(updatedUser.uid);
  } catch (e) {
    debugPrint('Failed to save FCM token: $e');
  }

  return credential;
}
 
 
Future<UserCredential> signIn({
  required String email,
  required String password,
}) async {
  final credential = await _auth.signInWithEmailAndPassword(
    email: email.trim(),
    password: password,
  );

  final user = credential.user;

  if (user != null) {
    await saveFCMToken(user.uid);
  }

  return credential;
}


 
  Future<void> signOut() async {
    await _auth.signOut();
  }


  Future<Map<String, dynamic>?> getUserData() async {
    final user = _auth.currentUser;

    if (user == null) {
      return null;
    }

    final doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .get();

    return doc.data();
  }
  Future<void> saveFCMToken(String uid) async {
  final messaging = FirebaseMessaging.instance;

  await messaging.requestPermission();

  final token = await messaging.getToken();

  if (token == null) return;

  await _firestore.collection('users').doc(uid).set({
    'fcmToken': token,
  }, SetOptions(merge: true));
}
}
