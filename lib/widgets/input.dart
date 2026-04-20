import 'package:flutter/material.dart';

class Input extends StatelessWidget {
  final TextEditingController loginController;
  final String name;
  final bool isPassword;
  const Input({
    super.key,
    required this.loginController,
    required this.name,
    required this.isPassword,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: loginController,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: name,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xffcecea6), width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red, width: 1.0),
        ),
      ),
    );
  }
}
