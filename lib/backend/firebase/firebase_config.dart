import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDmMgdST9ERfcglmWSCHrXW9ayL62nKwnY",
            authDomain: "mdbo-pro.firebaseapp.com",
            projectId: "mdbo-pro",
            storageBucket: "mdbo-pro.appspot.com",
            messagingSenderId: "1035893553474",
            appId: "1:1035893553474:web:c6126092cea2ea768670db",
            measurementId: "G-1XDSX2DL41"));
  } else {
    await Firebase.initializeApp();
  }
}
