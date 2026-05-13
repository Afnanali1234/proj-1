import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constant/colors.dart';

class Textwidget extends StatelessWidget {
  final double size;
  final String text;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  const Textwidget({
    super.key,
    required this.text,
    this.size = 22,
    this.fontWeight = FontWeight.bold,
    this.color = appcolor.secondary,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      text,
      style: GoogleFonts.roboto(
        fontWeight: fontWeight,
        fontSize: size,
        color: color,
      ),
    );
  }
}
