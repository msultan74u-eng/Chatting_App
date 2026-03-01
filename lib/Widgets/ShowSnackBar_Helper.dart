import 'package:flutter/material.dart';


class ShowSnackBarrHelper{

  void showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}