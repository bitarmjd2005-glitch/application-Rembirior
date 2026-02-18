import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:flutter/material.dart';

class ElevatedComp extends StatelessWidget {
  ElevatedComp({
    super.key,
    required this.elevated_text,
    required this.onpressed,
    this.colortext,
    this.colorbackg,
    this.height_e,
    this.width_e
  });
  String elevated_text;
  int? colortext;
  int? colorbackg;
  double? width_e;
  double? height_e;
  VoidCallback onpressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width *(width_e?? 0.9),
      child: ElevatedButton(
        onPressed: onpressed,
        child: Text(
          elevated_text,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Color(colortext ?? 0xffffffff),
          ),
        ),
        style: ElevatedButton.styleFrom(
          side: colorbackg != null ? BorderSide(color: Color(orange)) : null,
          backgroundColor: Color(colorbackg ?? 0xff3E4E2C),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),
      ),
    );
  }
}
