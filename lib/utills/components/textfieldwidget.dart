import 'package:flutter/material.dart';
import 'package:flutter_application_1/utills/constant/colors.dart';

class Textfieldwidget extends StatelessWidget {
  final String text;
  final IconData prefixicon;
  final IconData suffixicon;
  final double size;
  const Textfieldwidget(
      {super.key,
      required this.text,
      this.prefixicon = Icons.search_outlined,
      this.size = 25,
      this.suffixicon = Icons.filter_list});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 49,
        width: 380,
        decoration: BoxDecoration(
            color: const Color.fromARGB(82, 194, 218, 187),
            border: Border.all(color: const Color.fromARGB(0, 0, 0, 0)),
            borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9.0),
          child: TextFormField(
            decoration: InputDecoration(
                border: InputBorder.none,
                hintText: text,
                prefixIcon: Icon(
                  prefixicon,
                  size: size,
                  color: appcolor.primary,
                ),
                suffixIcon: Icon(
                  suffixicon,
                  size: size,
                  color: appcolor.primary,
                )),
          ),
        ),
      ),
    );
  }
}
