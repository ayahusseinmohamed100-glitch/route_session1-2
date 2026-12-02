import 'package:flutter/material.dart';
import 'package:route_session1/app_colors.dart';

typedef OnButtonClick = void Function(String);

class CalButton extends StatelessWidget {
  Color backgroundColor;
  int flex;
  OnButtonClick onButtonClick;
  String text;
  Color textColor;
  bool isIcon;
  CalButton({
    super.key,
    required this.onButtonClick,
    this.backgroundColor = AppColors.darkGreyColor,
    this.flex = 1,
    required this.text,
    this.textColor = AppColors.blueColor,
    this.isIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
        child: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: backgroundColor,
          onPressed: () {
            // TODO calling function
            onButtonClick(text);
          },
          child: isIcon
              ? Icon(Icons.close, color: AppColors.lightGreyColor)
              : Text(
                  text,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
        ),
      ),
    );
  }
}
