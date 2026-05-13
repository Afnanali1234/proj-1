import 'package:flutter/material.dart';

class circularLogowidget extends StatelessWidget {
  final String Image;
  const circularLogowidget({super.key, required this.Image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 250),
      child: Container(
          alignment: Alignment.topCenter,
          child: CircleAvatar(
            radius: 90,
            backgroundImage: AssetImage(
              Image,
            ),
          )),
    );
  }
}
