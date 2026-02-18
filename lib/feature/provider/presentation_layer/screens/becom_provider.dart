import 'dart:io';

import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/common/dropdownbutton_comp.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/category/buisnes_layer/category_controlled.dart';
import 'package:final_project_tamkeen/feature/city_state/buisnes_logic_layer/city_state_controller.dart';
import 'package:final_project_tamkeen/feature/provider/buisnes_logic_layer/becom_pr_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BecomProvider extends StatelessWidget {
  BecomProvider({super.key});

  @override
  TextEditingController name = TextEditingController();
  TextEditingController shop_name = TextEditingController();
  TextEditingController description = TextEditingController();
  
  TextEditingController whatsapp_num = TextEditingController();
  TextEditingController instagrame_link = TextEditingController();
  TextEditingController facebook_link = TextEditingController();
  TextEditingController phone_number = TextEditingController();
  GlobalKey<FormState> form_key = GlobalKey<FormState>();
  CityStateController cityStateController = Get.put(CityStateController());
  CategoryControlled _categoryControlled = Get.find<CategoryControlled>();
  RxString selectcountry = ''.obs;
  RxString selectstate = ''.obs;
  RxString selectedcat = ''.obs;
  RxString selectedsub = ''.obs;
  BecomProviderController becomProviderController = Get.put(
    BecomProviderController(),
  );
  File? img;

  ImagePicker imagePicker = ImagePicker();

  Future<void> uploadImage() async {
    var picked = await imagePicker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      img = File(picked.path);
    } else {}
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        image: background_app,
        height_cont_img: 0.2,
        column_img: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(back_icon),
            ),
            TextAddress(text: 'Become A Provider'),
            Text(
              'Fill This Form To sent A Request',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
        top: 0.28,
        height_cont: 1,
        child_cont: Container(
          child: Column(
            children: [
              Form(
                key: form_key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: MediaQuery.of(context).size.height * 0.04,
                  children: [
                    // camera
                    Center(
                      child: GestureDetector(
                        onTap: uploadImage,
                        child: Obx(
                          () => Container(
                            height: 100,
                            width: 125,
                            decoration: BoxDecoration(
                              color: Color(0xffFFD2B0),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: img == null
                                ? Image.asset('images/camera.png')
                                : Image.file(img!, fit: BoxFit.cover),
                          ),
                        ),
                    
                      ),
                    ),

                    Row(
                      spacing: MediaQuery.of(context).size.width * 0.05,
                      children: [
                        TextfieldComp(
                          controller: name,
                          labelt: "Provider Name",
                          valid: (value) {
                            if (value == null || value.isEmpty) {
                              return "enter your name";
                            }
                            if (value.length < 4) {
                              return 'enter complete name';
                            }
                            return null;
                          },
                          type: TextInputType.name,
                          prefixw: shop,
                          width: 0.43,
                        ),
                        TextfieldComp(
                          controller: shop_name,
                          labelt: "Shop Name",
                          valid: (value) {
                            if (value == null || value.isEmpty) {
                              return "enter shop name";
                            }
                            if (value.length < 4) {
                              return 'enter complete name';
                            }
                            return null;
                          },
                          type: TextInputType.name,
                          prefixw: description_icone,
                          width: 0.43,
                        ),
                      ],
                    ),
                    TextfieldComp(
                      height_textfield: 0.05,
                      controller: description,
                      labelt: 'Description...',
                      valid: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Description';
                        }
                        return null;
                      },
                      type: TextInputType.multiline,
                      prefixw: description_icone,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.9,
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Obx(() {
                            return DropdownbuttonComp(
                              icon_down:
                                  cityStateController.isloadingState.value
                                  ? SizedBox(
                                      child: CircularProgressIndicator(),
                                      height: 8,
                                      width: 8,
                                    )
                                  : SvgPicture.asset(dropdownbtton),

                              valid: (p0) {
                                if (p0 == null || p0.isEmpty) {
                                  return 'please choose your state';
                                }
                                return null;
                              },
                              width: 0.47,
                              hintText: 'state',
                              iconPre: icone_state,
                              value:
                                  cityStateController.states.any(
                                    (s) => s.id == selectstate.value,
                                  )
                                  ? selectstate.value
                                  : null,

                              items: cityStateController.states.map((state) {
                                return DropdownMenuItem<String>(
                                  value: state.id,
                                  child: Text(state.name),
                                );
                              }).toList(),
                              onChanged: (val) {
                                selectstate.value = val ?? '';
                                cityStateController.fetchstates(state_id: val);
                              },
                            );
                          }),
                          SizedBox(width: 10),
                          Obx(() {
                            return DropdownbuttonComp(
                              icon_down: cityStateController.isloadingCity.value
                                  ? SizedBox(
                                      child: CircularProgressIndicator(),
                                      height: 8,
                                      width: 8,
                                    )
                                  : SvgPicture.asset(dropdownbtton),

                              valid: (p0) {
                                if (p0 == null || p0.isEmpty) {
                                  return 'please choose your city';
                                }
                                return null;
                              },
                              width: 0.4,
                              hintText: 'City',
                              iconPre: icone_building,
                              value:
                                  cityStateController.filter_cities.any(
                                    (c) => c.id == selectcountry.value,
                                  )
                                  ? selectcountry.value
                                  : null,

                              items: cityStateController.filter_cities
                                  .map(
                                    (city) => DropdownMenuItem<String>(
                                      value: city.id,
                                      child: Text(city.name),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                selectcountry.value = val ?? '';
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                    











                    SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Obx(() {
                      return DropdownbuttonComp(
                        icon_down: _categoryControlled.isloading.value
                            ? SizedBox(
                                child: CircularProgressIndicator(),
                                height: 8,
                                width: 8,
                              )
                            : SvgPicture.asset(dropdownbtton),
                        value:
                            _categoryControlled.categories.any(
                              (c) => c.id == selectedcat.value,
                            )
                            ? selectedcat.value
                            : null,
                        items: _categoryControlled.categories
                            .map(
                              (c) => DropdownMenuItem<String>(
                                value: c.id,
                                child: Text(c.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            selectedcat.value = value;

                            selectedsub.value = '';
                            _categoryControlled.subList.clear();

                            _categoryControlled.fetch_sub_filter(cat_id: value);
                          }
                        },
                        width: 0.47,
                        hintText: 'Category',
                        iconPre: icone_state,
                        valid: (p0) {
                          if (p0 == null || p0.isEmpty) {
                            return 'please choose Category';
                          }
                          return null;
                        },
                      );
                    }),
                    Obx(() {
                      return DropdownbuttonComp(
                        icon_down: _categoryControlled.isloadingSub.value
                            ? SizedBox(
                                child: CircularProgressIndicator(),
                                height: 8,
                                width: 8,
                              )
                            : SvgPicture.asset(dropdownbtton),

                        valid: (p0) {
                          if (p0 == null || p0.isEmpty) {
                            return 'please choose SubCategory';
                          }
                          return null;
                        },
                        width: 0.43,
                        hintText: 'SubCategory',
                        iconPre: icone_building,
                        value:
                            _categoryControlled.subList.any(
                              (s) => s.id == selectedsub.value,
                            )
                            ? selectedsub.value
                            : null,

                        items: _categoryControlled.subList
                            .map(
                              (s) => DropdownMenuItem<String>(
                                value: s.id,
                                child: Text(s.name),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          selectedsub.value = val ?? '';
                        
                        },
                      );
                    }),
                  ],
                ),
              ),
                   TextfieldComp(
                      controller: whatsapp_num,
                      labelt: "Write Your Whatsapp Number",
                      valid: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter whats number';
                        }
                        if (value.length != 10 ||
                            value.toString().contains("09")) {
                          return "Enter complete number";
                        }
                        return null;
                      },
                      type: TextInputType.number,
                      prefixw: whatsapp,
                    ),
                    TextfieldComp(
                      controller: instagrame_link,
                      labelt: "Write Your Instagram link",
                      valid: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Instagram link';
                        }
                        return null;
                      },
                      type: TextInputType.text,
                      prefixw: instagram,
                    ),
                    TextfieldComp(
                      controller: facebook_link,
                      labelt: "Write Your Facebook link",
                      valid: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Facebook Link';
                        }
                        return null;
                      },
                      type: TextInputType.text,
                      prefixw: facebook,
                    ),
                    Obx(() {
                      if (becomProviderController.isloading.value) {
                        return Center(child: const CircularProgressIndicator());
                      } else {
                        return ElevatedComp(
                          elevated_text: "Send Request",
                          onpressed: () {
                            if (form_key.currentState!.validate()) {
                              becomProviderController.becomprovider(
                                shopNameAr: shop_name.text,
                                shopNameEn: shop_name.text,
                                descriptionAr: description.text,
                                descriptionEn: description.text,
                                subCategoryId: 2,
                                cityId: int.parse(selectcountry.value),
                                providerName: name.text,
                                socialValuewhats: whatsapp_num.text,
                                socialValueinsta: instagrame_link.text,
                                socialValueface: facebook_link.text,
                                image: img,
                              );
                            }
                          },
                        );
                      }
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
