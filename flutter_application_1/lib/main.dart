import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/auth/login.dart';
import 'package:flutter_application_1/auth/signup.dart';
import 'package:flutter_application_1/categoris/add_categoris.dart';
import 'package:flutter_application_1/homepage.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null ) {
        print('User is currently signed out!');
      } else {
        print('User is signed in!');
      }
    }
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        
        appBarTheme: AppBarTheme(
          color: Colors.grey[200],
          titleTextStyle: TextStyle(

          color: Color.fromARGB(255, 97, 123, 228),
          fontSize: 22,
          fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(
          color: Color.fromARGB(255, 97, 123, 228),
          )
        ),
        useMaterial3: false),
      debugShowCheckedModeBanner: false,
      home: (FirebaseAuth.instance.currentUser != null && FirebaseAuth.instance.currentUser!.emailVerified) ? Homepage() : Login(),

      routes: {
        "signup": (context) => Signup(),
        "login": (context) => Login(),
        "homepage": (context) => Homepage(),
        "addcategory": (context) => AddCategory(),
      },
    );
  }
}
