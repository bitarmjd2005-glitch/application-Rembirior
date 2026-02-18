import 'package:flutter/material.dart';

class TextAddress extends StatelessWidget {
  TextAddress({
    super.key,
    required this.text,
    this.size,
    this.weight,
    this.color,
  });
  String text;
  double? size;
  int? color;
  FontWeight? weight;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Color(color??0xffFBFCFE),
        fontSize: size ?? 28,
        fontWeight: weight ?? FontWeight.w700,
      ),
    );
  }
}
