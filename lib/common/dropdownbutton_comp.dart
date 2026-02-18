import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DropdownbuttonComp extends StatelessWidget {
  DropdownbuttonComp({
    super.key,
    required this.items,
    required this.onChanged,
    required this.width,
    required this.hintText,
    required this.iconPre,
    this.height,
    this.value,
    required this.valid,
    required this.icon_down
  });

  final List<DropdownMenuItem<String>> items;
  final void Function(String?) onChanged;
  final double width;
  final double? height;
  final String hintText;
  final String iconPre;
  final String? value;
  String? Function(String?) valid;
  Widget icon_down;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 93,
      width: MediaQuery.of(context).size.width * width,
      child: DropdownButtonFormField<String>(
        value: value,
        validator: valid,
        items: items,
        onChanged: onChanged,
        icon: icon_down,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SvgPicture.asset(iconPre),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.orange),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
