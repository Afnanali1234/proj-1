import 'package:flutter/material.dart';

import '../constant/colors.dart';

class Counterwidget extends StatelessWidget {
  const Counterwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topRight,
      decoration: BoxDecoration(
          color: appcolor.primary, borderRadius: BorderRadius.circular(20)),
      height: 60,
      width: 130,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.remove,
                  size: 25,
                  color: appcolor.secondary,
                )),
          ),
        ],
      ),
    );
  }
}
