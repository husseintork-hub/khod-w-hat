
// IMPORTANT: استبدل هذه القيم بملف google-services.json / GoogleService-Info.plist من حساب Firebase الخاص بك
// لا تستخدم أي حساب باسم المطور
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android: return android;
      case TargetPlatform.iOS: return ios;
      default: return android;
    }
  }
  static const FirebaseOptions android = FirebaseOptions(apiKey: 'PUT_YOUR_ANDROID_API_KEY', appId: 'PUT_YOUR_ANDROID_APP_ID', messagingSenderId: 'PUT_SENDER_ID', projectId: 'PUT_YOUR_PROJECT_ID', storageBucket: 'PUT_YOUR_PROJECT_ID.appspot.com');
  static const FirebaseOptions ios = FirebaseOptions(apiKey: 'PUT_YOUR_IOS_API_KEY', appId: 'PUT_YOUR_IOS_APP_ID', messagingSenderId: 'PUT_SENDER_ID', projectId: 'PUT_YOUR_PROJECT_ID', storageBucket: 'PUT_YOUR_PROJECT_ID.appspot.com', iosBundleId: 'com.khodwhat.app');
}
