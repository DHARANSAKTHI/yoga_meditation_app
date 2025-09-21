import 'package:flutter/material.dart';

class YogaText extends StatelessWidget {
  final String text;
  final bool isBold;
  final double fontSize;
  final TextAlign textAlign;
  final Color? color;

  const YogaText({
    Key? key,
    required this.text,
    this.isBold = false,
    this.fontSize = 16,
    this.textAlign = TextAlign.start,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: isBold ? 'PlayfairDisplay' : 'NotoSerif',
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        fontSize: fontSize,
        color: color ?? Colors.black,
      ),
    );
  }
}
