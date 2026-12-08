import 'package:flutter/material.dart';

typedef OnPlayerClick = void Function(int);

class BordTile extends StatelessWidget {
  String imageSymbol;
  int index;
  OnPlayerClick onPlayerClick;
  new({
    super.key,
    required this.imageSymbol,
    required this.index,
    required this.onPlayerClick,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          //calling
          onPlayerClick(index);
        },
        child: SizedBox(
          width: 150,
          height: 150,
          child: imageSymbol.isEmpty
              ? Container()
              : Image.asset('images/$imageSymbol.jpg'),
          // 'https://static.vecteezy.com/system/resources/previews/077/486/399/large_2x/black-letter-x-bold-three-dimensional-style-isolated-on-transparent-background-modern-design-simple-and-clean-suitable-for-graphic-design-digital-art-or-typography-projects-png.png',
        ),
      ),
    );
  }
}
