import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  final GlobalKey<FormState> form_key = GlobalKey<FormState>();
  RxBool secure_oldpass = true.obs;
  RxBool secure_newpass = true.obs;
  AuthControllor authControllor = Get.put(AuthControllor());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        image: background_app,
        height_cont_img: 0.25,
        column_img: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacer(),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(back_icon),
            ),
            Spacer(),
            TextAddress(text: 'Change Password'),
            Spacer(),
            Text(
              "Create your new password to access your account ",
              style: TextStyle(
                color: Color(0xffFBFCFE),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
        top: 0.28,
        height_cont: 0.8,
        child_cont: Column(
          spacing: 26,
          children: [
            Form(
              key: form_key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 24,
                children: [
                  Obx(() {
                    return TextfieldComp(
                      controller: oldPassword,
                      labelt: "old Password",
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
                      secure: secure_oldpass.value,
                      prefixw: icone_password,
                      suffixw: IconButton(
                        onPressed: () {
                          secure_oldpass..toggle();
                        },
                        icon: secure_oldpass.value
                            ? SvgPicture.asset(eye_close)
                            : SvgPicture.asset(icone_eye),
                      ),
                    );
                  }),
                  Obx(() {
                    return TextfieldComp(
                      width: 0.9,
                      controller: newPassword,
                      labelt: " New Password",
                      valid: (Value) {
                        if (Value == null || Value.isEmpty) {
                          return 'Enter new Password';
                        }
                        if (Value.length < 8) {
                          return ' you need to have more than 8 characters';
                        }

                        return null;
                      },
                      type: TextInputType.visiblePassword,
                      secure: secure_newpass.value,
                      prefixw: icone_password,
                      suffixw: IconButton(
                        onPressed: () {
                          secure_newpass.toggle();
                        },
                        icon: secure_newpass.value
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
                                  Get.back();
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

                  authControllor.changePassword(
                    old_password: oldPassword.text,
                    new_password: newPassword.text,
                    new_password_confirmation: newPassword.text,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
