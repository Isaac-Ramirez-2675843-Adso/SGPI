import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD7Y-GPa8nKUQQb35DOsnI8jnJelYtHXJU",
            authDomain: "sigepar.firebaseapp.com",
            projectId: "sigepar",
            storageBucket: "sigepar.firebasestorage.app",
            messagingSenderId: "219340030009",
            appId: "1:219340030009:web:a1d901560fd01cb8004de8"));
  } else {
    await Firebase.initializeApp();
  }
}
