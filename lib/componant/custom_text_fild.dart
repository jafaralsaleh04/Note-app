import 'package:flutter/material.dart';

class CustnmTextFild extends StatelessWidget {
  final String hint;
  final TextEditingController myController;
  const CustnmTextFild({super.key, required this.hint, required this.myController});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: myController,

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 18, color: Colors.grey),
        // contentPadding: EdgeInsets.symmetric(horizontal: 22, vertical: 1),
        contentPadding: EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(200),
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(200),
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
