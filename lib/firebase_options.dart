import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Web not configured',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'iOS not configured',
        );
      default:
        throw UnsupportedError(
          'Platform not supported',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyASiJgek-nkBaUPWv7BAzN8_qTF_1ThQx8",
    appId: "1:392548855077:android:d7ee53943dedc8c8bb3ecc",
    messagingSenderId: "392548855077",
    projectId: "staybeyond-240fc",
    storageBucket: "staybeyond-240fc.firebasestorage.app",
  );
}
