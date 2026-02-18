import 'dart:async';

import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:pinput/pinput.dart';

class VerifyForgetpass extends StatefulWidget {
  VerifyForgetpass({super.key, required this.phone});
  final String phone;
  @override
  State<VerifyForgetpass> createState() => _VerifyForgetpassState();
}

class _VerifyForgetpassState extends State<VerifyForgetpass> {
  int seconds = 60; //المدة
  Timer? timer; //نوع Timer سميناه //timer يتم تصفيره وحفظ الموقت داخله
  @override
  void initState() {
    //لحتى اول ما تبدا الصفحة تنبعت الرسالة ويبدا العد
    super.initState();
    startTimer();
  }

  void startTimer() {
    seconds = 60; //لحتى كل مرة يعيد العد من 60
    timer?.cancel(); //تصفير ما سبق لبداية عد جديد

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      //كما قلنا انو هو نوع timer بيحفظ الموقت
      setState(() {
        if (seconds > 0) {
          //مشان ما يعد تحت الصفر
          seconds--;
        } else {
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    //تصفير العداد عند الخروج من الصفحة
    timer?.cancel();
    super.dispose();
  }

  final AuthControllor authControllor = Get.put(AuthControllor());
  final GlobalKey<FormState> key_form = GlobalKey<FormState>();
  TextEditingController verifycontroller = TextEditingController();
  int for_ver = 0;
  int for_ver_fun() {
    if (for_ver == 0) {
      return 0;
    } else {
      return 1;
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Comp_screen_stack(
          image: background_app,
          width_cont_img: 0.9,
          height_cont_img: 0.2,
          margine_l_cont_img: 0.05,
          margine_t_cont_img: 0.08,
          column_img: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // spacing: details_addresses,
            children: [
              Spacer(),
              IconButton(
                onPressed: () {
                  Get.toNamed(login);
                },
                icon: SvgPicture.asset(back_icon),
              ),
              Spacer(),
              TextAddress(text: 'Verify your Phone number'),
              Spacer(),
              Text(
                "Enter the 4-digit OTP sent to :${widget.phone} ",
                style: TextStyle(
                  color: Color(0xffFBFCFE),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          top: 0.28,
          // padding_cont: EdgeInsetsGeometry.only(
          //   top: MediaQuery.of(context).size.height * 0.039,
          //   left: MediaQuery.of(context).size.width * 0.03,
          //   right: MediaQuery.of(context).size.width * 0.027,
          // ),
          height_cont: 0.77,
          child_cont: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: MediaQuery.of(context).size.height * 0.04,
            // spacing: 32,
            children: [
              Form(
                key: key_form,
                child: Column(
                  spacing: MediaQuery.of(context).size.height * 0.04,
                  children: [
                    Pinput(
                      length: 4,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'enter the verify';
                        } else {
                          return null;
                        }
                      },
                      controller: verifycontroller,
                    ),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Didn’t receive code ? ',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color(gray),
                            ),
                          ),
                          Text(
                            seconds > 0 ? "00:$seconds" : "00:00",
                            // seconds > 0
                            // ? "إعادة الإرسال خلال $_seconds ثانية"
                            // : "ما وصلتك الرسالة؟",
                            style: TextStyle(color: Color(orange)),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: seconds == 0
                          ? () {
                              // هون تبعت رسالة جديدة
                              // print("إرسال كود جديد...");
                              startTimer(); // إعادة تشغيل المؤقت

                              for_ver = for_ver + 1;
                            }
                          : null, // تعطيل الزر أثناء العد
                      child: Text(
                        'Resend Code',
                        style: TextStyle(
                          color: Color(orange),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    Obx(() {
                      if (authControllor.isloading.value) {
                        return const CircularProgressIndicator();
                      } else {
                        return ElevatedComp(
                          elevated_text: 'Verify',
                          onpressed: () {
                            if (key_form.currentState!.validate()) {
                              authControllor.VerifyForgetpass_(
                                phone: widget.phone,
                                code: verifycontroller.text,
                                for_verifiy_account: for_ver > 0 ? 1 : 0,
                              );
                            }
                          },
                        );
                      }
                    }),
                  ],
                ),
              ),
              SizedBox( height: 500)
            ],
          ),
        ),
      ),
    );
  }
}
