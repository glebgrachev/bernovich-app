import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyB-pgrYaqA8YAo0LqAS9VMhK3Il025x4g0",
            authDomain: "bernovich-cosm.firebaseapp.com",
            projectId: "bernovich-cosm",
            storageBucket: "bernovich-cosm.firebasestorage.app",
            messagingSenderId: "942398178562",
            appId: "1:942398178562:web:dc687c9cc3832c84f52e1b",
            measurementId: "G-LGYSKK6D0V"));
  } else {
    await Firebase.initializeApp();
  }
}
