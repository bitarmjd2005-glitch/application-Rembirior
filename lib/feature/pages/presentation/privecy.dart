import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/feature/notification/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class Privecy extends StatelessWidget {
  const Privecy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        image: background_app,
        height_cont_img: 0.1,
        column_img: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(back_icon),
            ),
            Text('Privacy Policy',style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500),),
            IconButton(onPressed: (){Get.to(NotificationScreen());}, icon:SvgPicture.asset(notification))
          ],
        ),
        top: 0.14,
        height_cont: 0.88,
        child_cont: SingleChildScrollView(child: Column(
          children: [Text('This agreement defines the terms under which users can access and use the app. It includes rules about account creation, appropriate use of the platform, and the rights and responsibilities of both the user and the service provider.')],
        ),)
      ),
    );
  }
}
