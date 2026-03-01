

import 'package:flutter/material.dart';

class DividerWidgets extends StatelessWidget {
   DividerWidgets({super.key, required this.color});

  Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Divider(
        color: color,
        thickness: 3,
        indent: 0,
        endIndent: 0,
      ),
    );
  }
}
