import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body:  Comp_screen_stack(
        image: background_app,
        height_cont_img: 0.04,
        column_img: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(
                arrow_left,
                height: 20,
                width: 24,
                fit: BoxFit.scaleDown,
              ),
            ),
            Spacer(),
            TextAddress(text: 'Privacy Policy', size: 24, weight: FontWeight.w500),
            Spacer(),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(notification),
            ),
          ],
        ),
        top: 0.14,
        height_cont: 0.85,
        child_cont: Column(children: [Text('texxxxxxxxxxxxxxxxxxxxxxxxxxttttttttttttttttttttttt')],)));
  }
}