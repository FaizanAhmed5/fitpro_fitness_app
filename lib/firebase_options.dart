// lib/firebase_options.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: "AIzaSyApgWOvRRrXNuHJpwSZdFOfeufY8ENrUQo",
      appId: "1:18346384218:android:86f75535aeeb5920207163",
      messagingSenderId: "18346384218",
      projectId: "myflutterproject-56fc7",
      storageBucket: "myflutterproject-56fc7.firebasestorage.app",
    );
  }
}
