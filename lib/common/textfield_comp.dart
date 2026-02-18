import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TextfieldComp extends StatelessWidget {
  TextfieldComp({
    super.key,
    this.width,
    this.height_textfield,
    required this.controller,
     this.labelt,
    required this.valid,
     this.onChang,
    required this.type,
    this.sizeicon,
    required this.prefixw,
    this.suffixw,
    this.secure,
    this.colorlabeltext
    
  });

  @override
  String? labelt;
  double? width;
  double? height_textfield;
  TextEditingController controller;
  String? Function(String?) valid;
  void Function(String)? onChang;
  String prefixw;
  Widget? suffixw;
  double? sizeicon = 22;
  TextInputType type;
  bool? secure;
  int? colorlabeltext;
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * (width ?? 0.9),
      child: TextFormField(
        autofocus: false,
        cursorColor: Color(0xffB0B0B0),
        showCursor: true,
        keyboardType: type,
        obscureText: secure ?? false,
        controller: controller,

        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(orange))),
          contentPadding: EdgeInsets.symmetric(
            vertical:
                MediaQuery.of(context).size.height *
                (height_textfield ?? 0.015),
          ),
          alignLabelWithHint: true,

          label: Text(
            labelt??'',
            style: TextStyle(
              color: Color(colorlabeltext??0xff767676 ),
              fontSize: colorlabeltext==null?12:14,
              fontWeight: FontWeight.w400,
            ),
          ),
          suffixIcon: Padding(
            padding: EdgeInsetsGeometry.all(2),
            child: suffixw,
          ),

          prefixIcon: Padding(
            padding: EdgeInsetsGeometry.all(5),
            child: SvgPicture.asset(prefixw),
          ),
          prefixIconConstraints: BoxConstraints(
            maxHeight: 30,
            maxWidth: 30,
            minHeight: 16,
            minWidth: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(color: Color(colorlabeltext??colortextfield), strokeAlign: 1),
          ),
        ),
        validator: valid,
        onChanged: onChang,
      ),
    );
  }
}
