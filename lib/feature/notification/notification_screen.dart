import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        image: background_app,
        height_cont_img: 0.09,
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
            TextAddress(
              text: 'Notifications',
              size: 24,
              weight: FontWeight.w500,
            ),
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
        height_cont: 0.9,
        child_cont: Column(
          spacing: 16,
          children: [
            Obx(() {
              // if(){return Center(child: const CircularProgressIndicator(),);}
              // if() mafy ad
              return ListView.builder(
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color:Color(0xffBBBBBB) ,))),
                    padding: EdgeInsets.only(bottom: 16),
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 158,
                    child: Column(
                      spacing: 12,
                      children: [
                    Text('title',style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.w500),),
                    Text('history',style: TextStyle(fontSize: 12,color: Color(0xffACACAC)),),
                    SizedBox(height: 5,),
                    Text('data',style: TextStyle(fontSize: 14),),
                    ],),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
