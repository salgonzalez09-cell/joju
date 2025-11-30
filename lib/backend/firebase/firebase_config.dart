import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyA8xvMa2Ic2oF9vteDDZVijCuUVTiPjEjI",
            authDomain: "jo-ju-su0x4b.firebaseapp.com",
            projectId: "jo-ju-su0x4b",
            storageBucket: "jo-ju-su0x4b.firebasestorage.app",
            messagingSenderId: "456451249166",
            appId: "1:456451249166:web:74e4f22bc64b236d98585f"));
  } else {
    await Firebase.initializeApp();
  }
}
