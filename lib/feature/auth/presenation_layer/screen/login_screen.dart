import 'dart:developer';

import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/measurement.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/city_state/buisnes_logic_layer/city_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final GlobalKey<FormState> form_key = GlobalKey<FormState>();
  RxBool securepass = true.obs;
  TextEditingController pass = TextEditingController();
  TextEditingController phone = TextEditingController();
  AuthControllor authControllor = Get.put(AuthControllor());
  CityStateController cityStateController = Get.put(CityStateController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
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
              Text(
                'Log in to your Account',
                style: TextStyle(
                  color: Color(0xffFBFCFE),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                'Welcome back! Log in to continue',
                style: TextStyle(
                  color: Color(0xffFBFCFE),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          top: 0.23,
          padding_cont: EdgeInsetsGeometry.only(
            top: MediaQuery.of(context).size.height * 0.039,
            left: MediaQuery.of(context).size.width * 0.03,
            right: MediaQuery.of(context).size.width * 0.03,
          ),
          height_cont: 0.82,
          color_cont: 0xffFBFCFE,
          child_cont: Column(
            spacing: MediaQuery.of(context).size.height * 0.04,
            children: [
              Form(
                key: form_key,
                child: Column(
                  spacing: MediaQuery.of(context).size.height * 0.04,
                  children: [
                    TextfieldComp(
                      controller: phone,
                      labelt: "Write Your Phone Number",
                      valid: (value) {
                        if (value == null || value.isEmpty) {
                          return 'enter your phone';
                        }
                        if (value.length < 8) {
                          return 'phone number must be longer than 8 number';
                        }
                        return null;
                      },
                      type: TextInputType.phone,
                      prefixw: icone_phone,
                    ),
                    Obx(() {
                      return TextfieldComp(
                        controller: pass,
                        labelt: "Write Password...",
                        valid: (value) {
                          if (value == null || value.isEmpty) {
                            return 'enter your password';
                          }
                          if (value.length < 8) {
                            return 'you need to have more than 8 characters';
                          }
                          return null;
                        },
                        type: TextInputType.visiblePassword,
                        secure: securepass.value,
                        suffixw: IconButton(
                          onPressed: () {
                            securepass.toggle();
                          },
                          icon: securepass.value
                              ? SvgPicture.asset(eye_close)
                              : SvgPicture.asset(icone_eye),
                        ),
                        prefixw: icone_password,
                      );
                    }),
                  ],
                ),
              ),
              Obx(() {
                return authControllor.isloading.value
                    ? const CircularProgressIndicator()
                    : ElevatedComp(
                        elevated_text: "Log in",
                        onpressed: () {
                          if (form_key.currentState!.validate()) {

                            authControllor.login(
                              phone: phone.text,
                              password: pass.text,
                            );
                  authControllor.fetchProfile();

                          }
                        },
                      );
              }),

              Container(
                child: TextButton(
                  onPressed: () {
                    Get.toNamed(forgetPassword);
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Color(0xffFF8C33),
                    ),
                  ),
                ),
                alignment: Alignment.centerRight,
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Divider(),
                  Container(
                    alignment: Alignment.center,
                    color: Colors.white,
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Or ',
                            style: TextStyle(color: Color(0xff717171)),
                          ),
                          TextSpan(text: "Enter as a Guest"),
                        ],
                      ),
                    ),
                    height: 38,
                    width: 142,
                  ),
                ],
              ),
              ElevatedComp(
                elevated_text: "Become a Provider",
                onpressed: () {
                  Get.toNamed(becomeaprovider);
                },
                colorbackg: 0xffFBFCFE,
                colortext: orange,
              ),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      ' Don’t have an account ?',
                      style: TextStyle(color: Color(0xff717171)),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(register);
                      },
                      child: Text(
                        ' Click here',
                        style: TextStyle(
                          color: Color(orange),
                          decoration: TextDecoration.underline,
                          decorationColor: Color(orange),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.5),
              
            ],
          ),
        ),
      ),
    );
  }
}
