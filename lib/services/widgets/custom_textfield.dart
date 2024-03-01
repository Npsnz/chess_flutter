import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isReadOnly;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isReadOnly = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextField(
        readOnly: isReadOnly,
        controller: controller,
        style: const TextStyle(
          color: Color(0xFF000000), // Set the desired input text color
        ),
        cursorColor: const Color(0xFF000000),
        decoration: InputDecoration(
          fillColor: const Color(0xffD6D9E7),
          filled: true,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF565656),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF565656), // Set the desired focused border color
            ),
            borderRadius: BorderRadius.circular(7.0),
          ),
        ),
      ),
    );
  }
}
