import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Services {

  ///     Method for Register user with email and password

  Future<void> registerUser(
    BuildContext context,
    String emailUser,
    String passwordUser,
  ) async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailUser,
      password: passwordUser,
    );
  }

  ///     Method for Register user with email and password

  Future<void> loginUser(
      BuildContext context,
      String emailUser,
      String passwordUser,
      ) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailUser,
      password: passwordUser,
    );
  }


  ///      Method for create snack bar with message

  void showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Center(child: Text(message))));
  }
}
