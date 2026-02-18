// import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
// import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/login_screen.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/home1page.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/navigator_bottom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final box = GetStorage();
  AuthControllor authControllor = Get.put(AuthControllor());
  @override
  void initState() {
    super.initState();
    GetStorage();
    checktoken();
  }

  Future<void> checktoken() async {
    await Future.delayed(Duration(seconds: 1));
    if (box.read('token') != null) {
          authControllor.fetchProfile();

      Get.offAll(NavigatorBottom());
    } else {
      Get.offAll(LoginScreen());
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Image.asset(img_splash)));
  }
}
