import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
   TextEditingController phone = TextEditingController();
  final GlobalKey<FormState> form_key = GlobalKey<FormState>();
  AuthControllor authControllor = Get.put(AuthControllor());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Comp_screen_stack(
          image: background_app,
          width_cont_img: 0.9,
          height_cont_img: 0.2,
          margine_l_cont_img: 0.05,
          column_img: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              IconButton(
                onPressed: () {
                  Get.toNamed(verify);
                },
                icon: SvgPicture.asset(back_icon),
              ),
              Spacer(),
              TextAddress(text: "Forget Password"),
              Spacer(),
              Text(
                "Enter your phone number to receive the code",
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              ),
            ],
          ),
          top: 0.28,
          padding_cont: EdgeInsetsGeometry.only(
            top: MediaQuery.of(context).size.height * 0.039,
            left: MediaQuery.of(context).size.width * 0.03,
            right: MediaQuery.of(context).size.width * 0.027,
          ),
          height_cont: 0.77,
          child_cont: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: MediaQuery.of(context).size.height * 0.04,
            children: [
              Form(
                key: form_key,
                child: TextfieldComp(
                  controller: phone,
                  labelt: "Write Your Phone Number",
                  valid: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter your phone';
                    }
                    if (value.length < 8) {
                      return 'you need to have more than 8 characters';
                    }
                    return null;
                  },
                  type: TextInputType.phone,
                  prefixw: icone_phone,
                ),
              ),
              Obx(() {
                if (authControllor.isloading.value) {
                  return Center(child: const CircularProgressIndicator());
                } else {
                  return ElevatedComp(
                    elevated_text: "Send Code",
                    onpressed: () {
                      if (form_key.currentState!.validate()) {
                        authControllor.forget_password(phone: phone.text);
                      }
                    },
                  );
                }
              }),
              SizedBox( height: 500)

            ],
          ),
        ),
      ),
    );
  }
}
