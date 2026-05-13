import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Logowidget extends StatelessWidget {
  final String imagepath;
  double width;
  double height;
  Logowidget(
      {super.key,
      required this.imagepath,
      this.width = 230,
      this.height = 230});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        imagepath,
        width: width,
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }
}
