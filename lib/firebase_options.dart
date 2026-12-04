import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Параметры проекта Firebase `family-budget-7623`.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (defaultTargetPlatform == TargetPlatform.android) return android;
    throw UnsupportedError('Firebase Analytics задан только для Android.');
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAKc0MqJ2Pv1XcXR8kX0Ytyenmt_rQ4D18',
    appId: '1:183017372085:android:12dc9b24b062cd9f1641fc',
    messagingSenderId: '183017372085',
    projectId: 'family-budget-7623',
    storageBucket: 'family-budget-7623.firebasestorage.app',
  );
}
