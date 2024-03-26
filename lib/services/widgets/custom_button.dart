import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final double radius;
  final bool enable;
  const CustomButton(
      {super.key,
      required this.onTap,
      required this.text,
      this.radius = 7.0,
      this.enable = true});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000),
            blurRadius: radius == 7 ? 5 : 30 + radius,
            spreadRadius: 0,
          )
        ],
      ),
      child: ElevatedButton(
        onPressed: enable ? onTap : null,
        style: ElevatedButton.styleFrom(
            minimumSize: Size(
              width,
              50,
            ),
            foregroundColor: const Color(0xFFFFFFFF),
            backgroundColor:
                enable ? const Color(0xFF111111) : Color.fromARGB(255, 255, 255, 255),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            )),
        child: Text(
          text,
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
