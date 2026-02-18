import 'dart:developer';
import 'dart:ui';

import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/common/dropdownbutton_comp.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/measurement.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/feature/city_state/buisnes_logic_layer/city_state_controller.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/login_screen.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_notifier.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';

class Registerr extends StatelessWidget {
  Registerr({super.key});
  final GlobalKey<FormState> form_key = GlobalKey<FormState>();
  TextEditingController first_name_c = TextEditingController();
  TextEditingController last_name_c = TextEditingController();
  TextEditingController phone_c = TextEditingController();
  TextEditingController password_c = TextEditingController();
  TextEditingController confirme_pass_c = TextEditingController();
  AuthControllor authControllor = AuthControllor();
  @override
  Widget build(BuildContext context) {
    RxBool isChecked = false.obs;
    RxBool securepass = true.obs;
    RxBool secureconfirm = true.obs;
    CityStateController cityStateController = Get.put(CityStateController());
    RxString selectcountry = ''.obs;
    RxString selectstate = ''.obs;
    Rx check = false.obs;
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Comp_screen_stack(
          image: background_app,
          width_cont_img: 0.9,
          height_cont_img: 0.15,
          margine_l_cont_img: 0.05,
          column_img: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: details_addresses,
            children: [
              Spacer(flex: 10),
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: SvgPicture.asset(back_icon),
                iconSize: 36,
              ),

              Text(
                'Sign up to create account',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  color: Colors.white,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          color_cont: 0xffFBFCFE,
          height_cont: 0.8,
          top: 0.29,

          child_cont: Column(
            // crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: MediaQuery.of(context).size.height * 0.04,
            children: [
              Form(
                key: form_key,
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: MediaQuery.of(context).size.height * 0.04,
                  children: [
                    Row(
                      spacing: MediaQuery.of(context).size.width * 0.05,
                      children: [
                        TextfieldComp(
                          type: TextInputType.name,
                          width: 0.43,
                          controller: first_name_c,
                          labelt: "First Name",
                          prefixw: icon_person,
                          valid: (Value) {
                            if (Value == null || Value.isEmpty) {
                              return 'Enter your first name';
                            }
                            if (Value.length < 2) {
                              return 'name must be longer than 2 letters';
                            }
                            return null;
                          },
                        ),
                        TextfieldComp(
                          type: TextInputType.name,
                          width: 0.43,
                          controller: last_name_c,
                          labelt: "Last Name",
                          prefixw: icon_person,
                          valid: (Value) {
                            if (Value == null || Value.isEmpty) {
                              return 'Enter your phone';
                            }
                            if (Value.length < 2) {
                              return 'phone must be equal 8 numbers';
                            }
                            return null;
                          },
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
                      icon_down: cityStateController.isloadingState.value?SizedBox(child: CircularProgressIndicator(),height: 8,width: 8,):SvgPicture.asset(dropdownbtton),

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

                                  cityStateController.fetchcities(
                                    state_id: value,
                                  );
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
                          Obx(() {
                           
                            return DropdownbuttonComp(
                      icon_down: cityStateController.isloadingCity.value?SizedBox(child: CircularProgressIndicator(),height: 8,width: 8,):SvgPicture.asset(dropdownbtton),

                              valid:(p0) {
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
                                selectcountry.value = val??'';
                               
                              },
                            );
                          }),                          
                        ],
                      ),
                    ),
                    Obx(() {
                      return TextfieldComp(
                        width: 0.9,
                        controller: password_c,
                        labelt: "Write Password...",
                        valid: (Value) {
                          if (Value == null || Value.isEmpty) {
                            return 'Enter your password';
                          }
                          if (Value.length < 8) {
                            return 'you need to have more than 8 characters';
                          }

                          return null;
                        },
                        type: TextInputType.visiblePassword,
                        secure: securepass.value,
                        prefixw: icone_password,
                        suffixw: IconButton(
                          onPressed: () {
                            securepass..toggle();
                          },
                          icon: securepass.value
                              ? SvgPicture.asset(eye_close)
                              : SvgPicture.asset(icone_eye),
                        ),
                      );
                    }),
                    Obx(() {
                      return TextfieldComp(
                        width: 0.9,
                        controller: confirme_pass_c,
                        labelt: "Confirm Password...",
                        valid: (Value) {
                          if (Value == null || Value.isEmpty) {
                            return 'Confirm your password';
                          }
                     
                          if (Value != password_c.text) {
                            return 'match your password';
                          }

                          return null;
                        },
                        type: TextInputType.visiblePassword,
                        secure: secureconfirm.value,
                        prefixw: icone_password,
                        suffixw: IconButton(
                          onPressed: () {
                            secureconfirm.toggle();
                          },
                          icon: secureconfirm.value
                              ? SvgPicture.asset(eye_close)
                              : SvgPicture.asset(icone_eye),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    return Checkbox(
                      value: isChecked.value,
                      onChanged: (val) {
                        isChecked.toggle();
                      },
                    );
                  }),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "I agree with",
                          style: TextStyle(color: Color(0xff717171)),
                        ),
                        TextSpan(
                          text: " terms & policies",
                          style: TextStyle(
                            color: Color(0xffFF8C33),
                            decoration: TextDecoration.underline,
                            decorationColor: Color(orange),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Obx(() {
                return authControllor.isloading.value
                    ? Center(child: const CircularProgressIndicator())
                    : ElevatedComp(
                        elevated_text: "Sign Up",
                        onpressed: () {
                          if (form_key.currentState!.validate()) {
                            authControllor.register(
                              first_name: first_name_c.text,
                              last_name: last_name_c.text,
                              phone: phone_c.text,
                              password: password_c.text,
                              password_confirmation: confirme_pass_c.text,
                              city_id: int.parse(selectcountry.value),
                            );
                  authControllor.fetchProfile();

                          }
                        },
                      );
              }),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
