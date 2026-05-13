import 'package:flutter/material.dart';

import '../constant/colors.dart';
import 'textwidet2.dart';

class countercontainer extends StatefulWidget {
  const countercontainer({super.key});

  @override
  State<countercontainer> createState() => _countercontainerState();
}

int price = 15;

int quantity = 1;

int get total => price * quantity;

class _countercontainerState extends State<countercontainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 120,
      decoration: BoxDecoration(
          color: appcolor.primary, borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: () {
                if (quantity > 1) {
                  setState(() {
                    quantity--;
                  });
                }
              },
              icon: Icon(
                Icons.remove,
                color: appcolor.secondary,
              )),
          Textwidget2(
            text: '$quantity',
            color: appcolor.secondary,
          ),
          IconButton(
              onPressed: () {
                setState(() {
                  quantity++;
                });
              },
              icon: Icon(
                Icons.add,
                color: appcolor.secondary,
              )),
        ],
      ),
    );
  }
}
