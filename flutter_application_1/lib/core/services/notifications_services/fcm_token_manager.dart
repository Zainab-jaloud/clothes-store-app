import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

Future<void> compareToken({
  required String generatedFcmToken,
}) async {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    debugPrint('No user is logged in');
    return;
  }

  if (generatedFcmToken.isEmpty) {
    debugPrint('FCM token is empty');
    return;
  }

  try {
    final userDoc = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid);

    final snapshot = await userDoc.get();
    final storedToken = snapshot.data()?['fcmToken'] as String?;

    if (storedToken != generatedFcmToken) {
      await userDoc.set({
        'fcmToken': generatedFcmToken,
      }, SetOptions(merge: true));

      debugPrint('FCM token saved to Firestore');
    } else {
      debugPrint('FCM token is already up to date');
    }
  } catch (e, stackTrace) {
    debugPrint('Error updating FCM token: $e');
    debugPrintStack(stackTrace: stackTrace);
  }
}

