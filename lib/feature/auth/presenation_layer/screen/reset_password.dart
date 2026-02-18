import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/measurement.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/widget/showdialog_resetpass.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ResetPassword extends StatefulWidget {
  ResetPassword({super.key, required this.phone, required this.code});
  final String phone;
  final String code;
  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  RxBool securepass = true.obs;
  RxBool secureconfirm = true.obs;
  TextEditingController password = TextEditingController();
  TextEditingController confirme_pass = TextEditingController();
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
          height_cont_img: 0.2,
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
              TextAddress(text: "Reset Password"),
              Spacer(),
              Text(
                "Create your new password to access your accout",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Colors.white,
                ),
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
                child: Column(
                  spacing: gap,
                  children: [
                    Obx(() {
                      return TextfieldComp(
                        width: 0.9,
                        controller: password,
                        labelt: "Write Password...",
                        valid: (Value) {
                          if (Value == null || Value.isEmpty) {
                            return 'Enter your password';
                          }
                          if (Value.length < 8) {
                            return ' you need to have more than 8 characters';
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
                        controller: confirme_pass,
                        labelt: "Confirm Password...",
                        valid: (Value) {
                          if (Value == null || Value.isEmpty) {
                            return 'Confirm your password';
                          }
                        
                          if (Value != password.text) {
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






                            ElevatedComp(
                elevated_text: "Reset Password",
                onpressed: () {
                  if (form_key.currentState!.validate()) {


                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      barrierColor: const Color(0xff909090),
                      builder: (context) {
                        return Center(
                          child: AlertDialog(


                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            contentPadding: EdgeInsets.zero,
                            content: Container(
                              height: MediaQuery.of(context).size.height * 0.29,
                              width: MediaQuery.of(context).size.width * 0.72,
                              padding: const EdgeInsets.all(26),
                              child: Column(
                                spacing: 26,
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Obx(() {
                                    return authControllor.isloading.value
                                        ? const CircularProgressIndicator()
                                        : const SizedBox(height: 24);
                                  }),

                                    Obx(() {
                                  return Text(
                                    authControllor.success_message.value
                                        ? 'Password Changed successfully'
                                        : 'Password Change Failed',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color:
                                          authControllor.success_message.value
                                          ? Color(orange)
                                          : Colors.red,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                }),

                                Obx(() {
                                  return Text(
                                    authControllor.success_message.value
                                        ? 'Password Change complete! You can now log in with your new password.'
                                        : authControllor.success_message.value
                                        ? 'Something went wrong, please try again.'
                                        : authControllor.errorMess.value,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff767676),
                                    ),
                                  );
                                }),
                                ],
                              ),
                            ),

                            actionsPadding: const EdgeInsets.only(bottom: 16),
                            actionsAlignment: MainAxisAlignment.center,
                            actions: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.5,
                                height: 45,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Get.toNamed(navigator_bar);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(orange),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                  child: const Text(
                                    'Ok',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );

                    authControllor.resetpass(
                      phone: widget.phone,
                      code: widget.code,
                      password: password.text,
                      password_confirmation: confirme_pass.text,
                    );
                  }
                },
              ),
              SizedBox( height: 500)
            ],
          ),
        ),
      ),
    );
  }
}
