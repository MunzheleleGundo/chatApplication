
import 'package:chatapplication/services/auth/auth_gate.dart';
import 'package:chatapplication/services/auth/auth_services.dart';
import 'package:chatapplication/services/auth/login_or_register.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:chatapplication/pages/login_page.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Use FirebaseOptions for all platforms
  final FirebaseOptions options = FirebaseOptions(
    apiKey: "AIzaSyDPerI6OX7lavH6SgvrwzQ4ZRqxqaVhctA",
    authDomain: "(link unavailable)",
    projectId: "chatapplication-5eca4",
    storageBucket: "(link unavailable)",
    messagingSenderId: "350880607426",
    appId: "1:350880607426:web:1451894ac7fdef17a19f5b",
  );

  try {
    await Firebase.initializeApp(options: options);
  } catch (e) {
    print("Firebase initialization error: $e");
  }

  runApp(
    ChangeNotifierProvider(
      create: (context) => AuthServices(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );
  }
}






