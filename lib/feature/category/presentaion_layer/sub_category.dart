import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/category/data_layer/module/category_class.dart';
import 'package:final_project_tamkeen/feature/category/buisnes_layer/category_controlled.dart';
import 'package:final_project_tamkeen/feature/notification/notification_screen.dart';
import 'package:final_project_tamkeen/feature/provider/buisnes_logic_layer/provider_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

class SubCategory extends StatefulWidget {
  SubCategory({super.key, required this.category});
  final CategoryClass category;

  @override
  State<SubCategory> createState() => _SubCategoryState();
}

class _SubCategoryState extends State<SubCategory> {
  CategoryControlled _categoryControlled = Get.find<CategoryControlled>();
  ProviderController _providerController = Get.find<ProviderController>();
  TextEditingController search_c = TextEditingController();
  @override
  void initState() {
    super.initState();
    _categoryControlled.fetchSub();
  }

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
              text: _categoryControlled.selectedCategoryname.value,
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
                // _providerController.fetchprovide(name: val);
                _categoryControlled.fetchSub(name: val);
              },
              type: TextInputType.webSearch,
              prefixw: search_icone,
              suffixw: IconButton(
                onPressed: () {},
                icon: SvgPicture.asset(setting_sliders),
              ),
            ),
            SizedBox(height: 10,),
            SizedBox(
              height: 90,
              width: MediaQuery.of(context).size.width * 0.9,
              child: Obx(() {
                if (_categoryControlled.isloadingSub.value) {
                  return Center(child: const CircularProgressIndicator());
                } else {
                  return Directionality(textDirection: TextDirection.ltr,
                    child: ListView.builder(scrollDirection: Axis.horizontal,
                      itemCount: _categoryControlled.subCategories_L.length,
                      itemBuilder: (context, index) {
                        final sub = _categoryControlled.subCategories_L[index];
                        return GestureDetector(
                          onTap: () {
                            // _providerController.fetchprovide(category_id: index);
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
                            height: 110,
                            width: 80,
                            child: Column(
                              spacing: 10,
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Color(0xffEAF0FC),
                                  child: SvgPicture.string(
                                    sub.image,
                                    height: 32,
                                    width: 32,
                                    color: Color.fromARGB(255, 7, 13, 26),
                                  ),
                                ),
                                Text(
                                  sub.name,
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 162, 181, 220),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
              }),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              width: MediaQuery.of(context).size.width * 0.9,
              child: Obx(() {
                if (_providerController.isloading.value) {
                  return Center(child: const CircularProgressIndicator());
                } else {
                  return ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: _providerController.providers.length,
                    itemBuilder: (context, index) {
                      final provider = _providerController.providers[index];
                      return Container(
                        height: MediaQuery.of(context).size.height * 0.13,
                        width: MediaQuery.of(context).size.width * 0.95,
                        margin: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          border: BoxBorder.all(
                            color: Color(0xffB0B0B0),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              height: 97,
                              width: 170,
                              child: Column(
                                spacing:
                                    MediaQuery.of(context).size.height * 0.008,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    provider.provider_name,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff2C371F),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                    width: 190,
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          eye,
                                          color: Color(orange),
                                        ),
                                        SizedBox(width: 3),
                                        Text.rich(
                                          TextSpan(
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xff717171),
                                            ),
                                            children: [
                                              TextSpan(text: provider.views),
                                              TextSpan(text: ' Views'),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                    width: 170,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: _providerController
                                          .providers[index]
                                          .name_tage
                                          .length,
                                      itemBuilder: (context, indextag) {
                                        final tag = _providerController
                                            .providers[index]
                                            .name_tage[indextag];
                                        return Container(
                                          margin: EdgeInsets.all(2),
                                          width: 64,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: Color(0xffBFCBE3),
                                            borderRadius: BorderRadius.circular(
                                              2,
                                            ),
                                          ),
                                          child: Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(text: '# '),
                                                TextSpan(text: tag.name),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Icon(Icons.abc),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.04,
                              width: MediaQuery.of(context).size.width * 0.08,
                              child: IconButton(
                                onPressed: () {
                                  _providerController.selectProvider(
                                    provider.id,
                                  );
                                  print('leeeeeeengthhhhhhhh');
                                  print(_providerController.providers.length);
                                  Get.toNamed(providerDetails);
                                },
                                icon: SvgPicture.asset(angle_right),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
