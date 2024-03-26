import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isReadOnly;
  final String? Function(String?)? validator;
  final bool isObscure;
  final bool allowSpace;
  final int maxLegnth;

  const CustomTextField(
      {super.key,
      required this.controller,
      required this.hintText,
      this.isReadOnly = false,
      this.validator,
      this.isObscure = false,
      this.allowSpace = false,
      this.maxLegnth = 20});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextFormField(
        inputFormatters: (allowSpace)
            ? null
            : [
                FilteringTextInputFormatter.deny(RegExp(r"\s"))
              ], //ป้องกันการกด space
        obscureText: isObscure, //ปิดรหัสผ่าน
        validator: validator, //Function ที่ใช้ในการตรวจสอบ input
        readOnly: isReadOnly,
        maxLength: maxLegnth, //จำกัดความยาวของ input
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
            contentPadding:
                const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color:
                    Color(0xFF565656), // Set the desired focused border color
              ),
              borderRadius: BorderRadius.circular(7.0),
            ),
            errorStyle: const TextStyle(
                color: Colors.red, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
