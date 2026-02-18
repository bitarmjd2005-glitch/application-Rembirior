import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/category/data_layer/module/category_class.dart';
import 'package:final_project_tamkeen/feature/category/buisnes_layer/category_controlled.dart';
import 'package:final_project_tamkeen/feature/category/presentaion_layer/sub_category.dart';
import 'package:final_project_tamkeen/feature/notification/notification_screen.dart';
import 'package:final_project_tamkeen/feature/provider/buisnes_logic_layer/provider_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Categoryy extends StatefulWidget {
  const Categoryy({super.key});

  @override
  State<Categoryy> createState() => _CategoryyState();
}

class _CategoryyState extends State<Categoryy> {
  RxInt selectedCat = 0.obs;
  ProviderController _providerController = Get.find<ProviderController>();
  CategoryControlled _categoryControlled = Get.put(CategoryControlled());
  TextEditingController search_c = TextEditingController();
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
              text: 'All Category',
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
                _categoryControlled.fetchCategories(namecategory: val);
              },
              type: TextInputType.webSearch,
              prefixw: search_icone,
            ),
            Obx(() {
              if (_categoryControlled.isloading.value) {
                return Center(child: const CircularProgressIndicator());
              } else {
                return SizedBox(
                  height: 600,
                  // width: MediaQuery.of(context).size.width * 0.9,
                  width: 400,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: _categoryControlled.categories.length,
                    itemBuilder: (context, index) {
                      final elementcategory =
                          _categoryControlled.categories[index];
                      return GestureDetector(
                        onTap: () {
                          _categoryControlled.selectedCategoryId.value =
                              elementcategory.id;
                          _categoryControlled.selectedCategoryname.value =
                              elementcategory.name;
                          Get.to(SubCategory(category: elementcategory));
                        },
                        child: Container(
                          height: 89,
                          width: 76,
                          child: Column(
                            spacing: 10,
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: Color(0xffEAF0FC),
                                child: SvgPicture.string(
                                  elementcategory.image,
                                  height: 32,
                                  width: 32,
                                  color: Color.fromARGB(255, 176, 196, 235),
                                ),
                              ),
                              Text(
                                elementcategory.name,
                                style: TextStyle(
                                  color: Color.fromARGB(255, 227, 235, 253),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20,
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
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
