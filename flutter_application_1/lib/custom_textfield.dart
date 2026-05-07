import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String texto;
  final bool esPassword;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.texto,
    this.esPassword = false,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: 600,
      child: TextField(
        controller: controller,
        obscureText: esPassword,
        decoration: InputDecoration(
          hintText: texto,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}