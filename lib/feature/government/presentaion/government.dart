import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/common/launcher_url.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/government/buisnes_logic_layer/gov_controller.dart';
import 'package:final_project_tamkeen/feature/notification/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';

class Government extends StatelessWidget {
  Government({super.key});
  final box = GetStorage();
  TextEditingController search_c = TextEditingController();
  GovController govController = Get.put(GovController());
  List<String> iconShowbottom = [icone_phone, facebook, instagram];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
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
            TextAddress(
              text: 'Government entities',
              size: 24,
              weight: FontWeight.w500,
            ),
            Spacer(),
            IconButton(
              onPressed: () {
                Get.to(NotificationScreen());
              },
              icon: SvgPicture.asset(notification),
            ),
          ],
        ),
        top: 0.14,
        height_cont: 0.85,
        child_cont: Column(
          children: [
            TextfieldComp(
              controller: search_c,
              labelt: "Search..",
              colorlabeltext: gray_fateh,
              valid: (value) {},
              onChang: (val) {
                govController.fetchGov(name: val);
              },
              type: TextInputType.webSearch,
              prefixw: search_icone,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.8,
              width: MediaQuery.of(context).size.width * 0.9,
              child: Obx(() {
                if (govController.isloading.value) {
                  return Center(child: const CircularProgressIndicator());
                } else {
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 24,
                    ),
                    itemCount: govController.govs.length,
                    itemBuilder: (context, index) {
                      final gov = govController.govs[index];

                      return InkWell(
                        child: Container(
                          padding: EdgeInsets.only(
                            bottom: 16,
                            top: 20,
                            right: 12,
                            left: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xff3E4E2C),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: MediaQuery.of(context).size.height * 0.02,
                          width: MediaQuery.of(context).size.width * 0.8,
                          // width: 25,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            // spacing: 12,
                            children: [
                              SvgPicture.asset(
                                government_unavtive,
                                color: Color(0xff7E8872),
                              ),
                              Text(gov.name, style: TextStyle(fontSize: 15)),
                              // SvgPicture.asset(
                              //   height: 5,
                              //   whatsapp,
                              //   color: Color(0xff7E8872),
                              // ),
                            ],
                          ),
                        ),
                        onTap: () {
                          showModalBottomSheet(
                            backgroundColor: Color(0xffFFFFFF),
                            isDismissible: true,
                            isScrollControlled: true,
                            showDragHandle: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(40),
                              ),
                            ),
                            context: context,
                            builder: (context) {
                              return Container(
                                width: double.infinity,
                                height:
                                    MediaQuery.of(context).size.height * 0.25,
                                child: Column(
                                  spacing: 16,
                                  children: [
                                    SizedBox(
                                      height: 45,
                                      width: 300,
                                      child: Row(
                                        children: [
                                          Spacer(),
                                          Center(
                                            child: Text(
                                              gov.name,
                                              style: TextStyle(fontSize: 20),
                                            ),
                                          ),
                                          Spacer(),
                                          SizedBox(width: 40),
                                          IconButton(
                                            onPressed: () {
                                              Get.back();
                                            },
                                            icon: SvgPicture.asset(close_icone),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 50,
                                      width: 376,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: gov.socialName.length,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final socialItem =
                                              gov.socialName[index];

                                          return Container(
                                            height: 40,
                                            margin: EdgeInsets.all(3),
                                            width: 120,
                                            child: ElevatedButton(
                                              onPressed: () {
                                                LauncherUrll().openLink(
                                                  socialItem.name,
                                                  socialItem.link,
                                                );
                                              },
                                              child: Row(
                                                spacing: 10,
                                                children: [
                                                  SvgPicture.asset(
                                                    iconShowbottom[index],
                                                  ),
                                                  Text(
                                                    gov.socialName[index].name,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 9,
                                                      color: Color(orange),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                side: BorderSide(
                                                  color: Color(orange),
                                                ),
                                                backgroundColor: Color(
                                                  0xffFFFFFF,
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(7),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                }
              }),
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
