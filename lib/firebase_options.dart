import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'dart:io' show Platform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    } else if (Platform.isIOS) {
      return ios;
    } else {
      throw UnsupportedError('This platform is not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyCFHwEvoZT2-iWms-1u9a0Jh3FOMRAnZPs",
    appId: "1:751271868664:android:bd85bcb887ced5f915630d",
    messagingSenderId: "751271868664",
    projectId: "chatapp-7617f",
    storageBucket: "chatapp-7617f.firebasestorage.app",
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "YOUR_IOS_API_KEY",
    appId: "YOUR_IOS_APP_ID",
    messagingSenderId: "YOUR_IOS_MESSAGING_SENDER_ID",
    projectId: "chatapp-7617f",
    storageBucket: "chatapp-7617f.firebasestorage.app",
  );
}