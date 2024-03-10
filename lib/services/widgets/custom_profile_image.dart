import 'package:flutter/material.dart';

class CustomProfileImage extends StatelessWidget {
  final Image image;
  final double width;
  final double height;
  const CustomProfileImage({super.key, required this.image, this.width = 100, this.height = 100});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          image: DecorationImage(
            image: image.image,
            fit: BoxFit.fill,
          ),
          borderRadius: BorderRadius.circular(10)),
    );
  }
}
