import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String text;
  final bool isObscureText;
  final TextEditingController controller;
  const MyTextField({
    super.key,
    required this.text,
    required this.controller,
    this.isObscureText = false
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: TextField(
        obscureText: isObscureText,
        controller: controller,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary)
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary)
          ),
          fillColor: Theme.of(context).colorScheme.secondary,
          filled: true,
          hintText: text,
          hintStyle: TextStyle(color: Theme.of(context).colorScheme.inversePrimary)
        ),
      ),
    );
  }
}