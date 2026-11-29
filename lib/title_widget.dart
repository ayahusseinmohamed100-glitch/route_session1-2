import 'package:flutter/material.dart';

// ignore: must_be_immutable
class TitleWidget extends StatelessWidget {
  String title;
  double paddingVertical;
  double radius;
  TitleWidget({
    super.key,
    required this.title,
    this.radius = 40,
    this.paddingVertical = 8,
  });

  //const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: paddingVertical),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 9, 35, 10),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: .bold, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
