import 'package:flutter/material.dart';

class CustomTextFieldWidgets extends StatelessWidget {
  CustomTextFieldWidgets({
    super.key,
    required this.hint,
    required this.onChanged,
  });

  String hint;
  Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 20, 12, 0),
      child: TextFormField(
        onChanged: onChanged,
                                   ///               Validator
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Required';
          }

          if (value.length < 6) {
            return 'Must be at least 6 characters';
          }

          return null;
        },

        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.indigoAccent),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.indigoAccent),
            borderRadius: BorderRadius.circular(6),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: Colors.indigoAccent),
          ),
        ),
      ),
    );
  }
}
