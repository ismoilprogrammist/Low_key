import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class InputSearch extends StatelessWidget {
  final TextEditingController loginController;
  final String name;
  final bool isPassword;
  const InputSearch({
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

      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        prefixIcon: Icon(
          LucideIcons.search,
          color: Colors.grey.shade400,
          size: 15,
        ),
        contentPadding: EdgeInsets.zero,

        hintText: name,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xffcecea6), width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red, width: 1.0),
        ),
      ),
    );
  }
}
