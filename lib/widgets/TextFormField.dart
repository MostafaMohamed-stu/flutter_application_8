import 'package:flutter/material.dart';

class Textformfield extends StatelessWidget {
  final TextEditingController controller;
  final String name;
  final IconData icon;
  const Textformfield({
    super.key,
    required this.controller,
    required this.icon,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please Enter Your $name.";
        }
        return null;
      },
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        prefixIcon: Icon(icon),
        label: Text(name),
      ),
    );
  }
}
