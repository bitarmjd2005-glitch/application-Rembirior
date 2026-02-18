import 'dart:io';

import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/common/dropdownbutton_comp.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/city_state/buisnes_logic_layer/city_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

class EditProfile extends StatefulWidget {
  EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  TextEditingController first_name_c = TextEditingController();

  TextEditingController last_name_c = TextEditingController();

  TextEditingController phone_c = TextEditingController();

  CityStateController cityStateController = Get.put(CityStateController());

  AuthControllor authControllor = Get.find<AuthControllor>();

  RxString selectcountry = ''.obs;

  RxString selectstate = ''.obs;

  final GlobalKey<FormState> form_key = GlobalKey<FormState>();

  final box = GetStorage();

  File? img;

  ImagePicker imagePicker = ImagePicker();

  Future<void> imageselector() async {
    var picked = await imagePicker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      img = File(picked.path);
    } else {}
  }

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
              text: 'Edit Profile',
              size: 24,
              weight: FontWeight.w500,
            ),
            Spacer(),
            IconButton(
              onPressed: () {
                Get.toNamed(notification);
              },
              icon: SvgPicture.asset(notification),
            ),
          ],
        ),
        top: 0.14,
        height_cont: 0.85,
        child_cont: Form(
          key: form_key,
          child: Column(
            spacing: 16,
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Obx(() {
                    if (img == null) {
                      return CircleAvatar(
                        backgroundImage:
                            authControllor.user.value?.image == null ||
                                authControllor.user.value?.image == ''
                            ? AssetImage(
                                'images/WhatsApp Image 2026-02-09 at 4.11.02 PM.jpeg',
                              )
                            : NetworkImage(authControllor.user.value!.image),

                        radius: 61,
                      );
                    } else {
                      return CircleAvatar(
                        backgroundImage: FileImage(img!),
                        radius: 61,
                      );
                    }
                  }),
                  GestureDetector(
                    child: SvgPicture.asset(editt_icon),
                    onTap: () {
                      imageselector();
                    },
                  ),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  TextfieldComp(
                    controller: first_name_c,
                    labelt: 'fist name',
                    valid: (Value) {
                      if (Value == null || Value.isEmpty) {
                        return 'Enter your first name';
                      }
                      if (Value.length < 2) {
                        return 'name must be longer than 2 letters';
                      }
                      return null;
                    },
                    type: TextInputType.name,
                    prefixw: icon_person,
                    width: 0.43,
                  ),
                  TextfieldComp(
                    controller: last_name_c,
                    labelt: 'last name',
                    valid: (Value) {
                      if (Value == null || Value.isEmpty) {
                        return 'Enter your last name';
                      }
                      if (Value.length < 2) {
                        return 'name must be longer than 2 letters';
                      }
                      return null;
                    },
                    type: TextInputType.name,
                    prefixw: icon_person,
                    width: 0.43,
                  ),
                ],
              ),

              TextfieldComp(
                controller: phone_c,
                labelt: "Write Your Phone Number",
                valid: (Value) {
                  if (Value == null || Value.isEmpty) {
                    return 'Enter your password';
                  }
                  if (Value.length < 8) {
                    return 'your password must be more than 8 characters';
                  }
                  return null;
                },
                type: TextInputType.phone,
                prefixw: icone_phone,
              ),

              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Obx(() {
                      return DropdownbuttonComp(
                        icon_down: cityStateController.isloadingState.value
                            ? SizedBox(
                                child: CircularProgressIndicator(),
                                height: 8,
                                width: 8,
                              )
                            : SvgPicture.asset(dropdownbtton),
                        value:
                            cityStateController.states.any(
                              (c) => c.id == selectstate.value,
                            )
                            ? selectstate.value
                            : null,
                        items: cityStateController.states
                            .map(
                              (state) => DropdownMenuItem<String>(
                                value: state.id,
                                child: Text(state.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            selectstate.value = value;

                            selectcountry.value = '';
                            cityStateController.all_cities.clear();

                            cityStateController.fetchcities(state_id: value);
                          }
                        },
                        width: 0.47,
                        hintText: 'state',
                        iconPre: icone_state,
                        valid: (p0) {
                          if (p0 == null || p0.isEmpty) {
                            return 'please choose your state';
                          }
                          return null;
                        },
                      );
                    }),
                    Spacer(),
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
                        width: 0.43,
                        hintText: 'City',
                        iconPre: icone_building,
                        value:
                            cityStateController.all_cities.any(
                              (c) => c.id == selectcountry.value,
                            )
                            ? selectcountry.value
                            : null,

                        items: cityStateController.all_cities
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
              Obx(() {
                if (authControllor.isloading.value) {
                  return Center(child: const CircularProgressIndicator());
                }
                return ElevatedComp(
                  elevated_text: 'Save',
                  onpressed: () {
                    if (form_key.currentState!.validate()) {
                      authControllor.editeProfile(
                        first_name: first_name_c.text,
                        last_name: last_name_c.text,
                        city_id: int.parse(selectcountry.value),
                        image: img,
                      );
                    }
                  },
                );
              }),
              
              SizedBox(height: 500),
            ],
          ),
        ),
      ),
    );
  }
}
