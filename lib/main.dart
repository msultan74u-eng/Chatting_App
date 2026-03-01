import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:regiseration_app/Pages/Registeration_Pages.dart';

import 'Pages/Chating_Page.dart';
import 'Pages/Forget_Page.dart';
import 'Pages/LogIn_Page.dart';
import 'firebase_options.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(                                 ///     adding initializeApp
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const RegistrationApp());
}

///                 Color      →         0398EF

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes:
      {
        RegisterPages.id : (context)=>(RegisterPages()),
        ForgetPage.id : (context)=>(ForgetPage()),
        ChattingPage.id : (context)=>(ChattingPage()),
        LoginPage.id : (context)=>(LoginPage()),
      },


      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: LoginPage(),
    );
  }
}
