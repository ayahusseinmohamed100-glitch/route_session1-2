import 'package:flutter/material.dart';
import 'package:route_session1/title_widget.dart';

class CategoryWidget extends StatelessWidget {
  String title;
  CategoryWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      clipBehavior: Clip.antiAlias, //TODO image with borderradius muut be used "clipBehavior: Clip.antiAlias"
      width: 195,
      height: 231,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        alignment: AlignmentGeometry.bottomCenter,
        children: [
          Image.asset(
            'images/cat.jpg',
            width: double.infinity,
            height: 231,
            fit: BoxFit.fill,
          ),
          TitleWidget(title: title),
        ],
      ),
    );
  }
}
