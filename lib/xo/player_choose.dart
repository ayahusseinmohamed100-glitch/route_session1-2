import 'package:flutter/material.dart';

class PlayerChoose extends StatelessWidget {
  String imagePath;
  new({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Image.network(
        width: 150,
        height: 150,
        imagePath,
        // 'https://static.vecteezy.com/system/resources/previews/077/486/399/large_2x/black-letter-x-bold-three-dimensional-style-isolated-on-transparent-background-modern-design-simple-and-clean-suitable-for-graphic-design-digital-art-or-typography-projects-png.png',
      ),
    );
  }
}
