import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constant/colors.dart';

// ignore: must_be_immutable
class Buttonwidget extends StatelessWidget {
  final Color color;
  final Color textcolor;
  String text;

  VoidCallback Ontap;
  Buttonwidget(
      {super.key,
      required this.text,
      this.color = Colors.white,
      required this.Ontap,
      this.textcolor = appcolor.primary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: Ontap,
        child: Container(
          width: 345,
          height: 50,
          decoration: BoxDecoration(
              color: color, borderRadius: BorderRadius.circular(15)),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                  fontWeight: FontWeight.bold, fontSize: 20, color: textcolor),
            ),
          ),
        ),
      ),
    );
  }
}
