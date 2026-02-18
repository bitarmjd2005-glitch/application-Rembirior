import 'dart:io';

import 'package:final_project_tamkeen/feature/auth/data_layer/module/profile_class.dart';
import 'package:final_project_tamkeen/feature/auth/data_layer/source/auth_service.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/change_password.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/login_screen.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/reset_password.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/verify_code.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/verify_forgetpass.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/navigator_bottom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';

class AuthControllor extends GetxController {
  final AuthService authService = AuthService();
  RxBool isloading = false.obs;
  Rxn<ProfileClass> user = Rxn<ProfileClass>();

  Future<void> fetchProfile() async {
    try {
      isloading.value = true;

      final response = await authService.getprofile();
      user.value = response;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isloading.value = false;
    }
  }

  ////////////////////////////edit prifile
  Future<void> editeProfile({
    required String first_name,
    required String last_name,
    required int city_id,
    File? image,
  }) async {
    try {
      isloading.value = true;
      bool success = await authService.editProfile(
        first_name: first_name,
        last_name: last_name,
        city_id: city_id,
        image: image,
      );
      if (success) {
        isloading.value = false;
        fetchProfile();
        Get.back();
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar('Edite your Profile Failed', e.toString());
    }
  }

  //////////////////////////logout
  Future<void> logout() async {
    try {
      isloading.value = true;
      bool success = await authService.logout();
      if (success) {
        isloading.value = false;
        // fetchProfile();

        Get.snackbar(
          'logout success',
          '',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(LoginScreen());
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'logout failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloading.value = false;
    }
  }

  Future<void> register({
    required String first_name,
    required String last_name,
    required String phone,
    required String password,
    required String password_confirmation,
    required int city_id,
  }) async {
    try {
      isloading.value = true;
      bool success = await authService.register(
        first_name: first_name,
        last_name: last_name,
        phone: phone,
        password: password,
        password_confirmation: password_confirmation,
        city_id: city_id,
      );
      if (success) {
        isloading.value = false;
        fetchProfile();

        Get.snackbar(
          'register success',
          'welcome!',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(VerifyCode(phone: phone));
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'register failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future<void> otp({
    required String phone,
    required String code,
    required int for_verifiy_account,
  }) async {
    try {
      isloading.value = true;
      bool success = await authService.otp(
        phone: phone,
        code: code,
        for_verifiy_account: for_verifiy_account,
      );
      if (success) {
        isloading.value = false;
        Get.snackbar(
          'otp successs',
          'welcome !',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(NavigatorBottom());
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'otp failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future<void> login({required String phone, required String password}) async {
    try {
      isloading.value = true;
      bool success = await authService.login(phone: phone, password: password);
      if (success) {
        isloading.value = false;
        fetchProfile();
        Get.snackbar(
          'log in success',
          'welcome!',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(NavigatorBottom());
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'log in failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future<void> forget_password({required String phone}) async {
    try {
      isloading.value = true;
      bool success = await authService.forget_password(phone: phone);
      if (success) {
        isloading.value = false;
        Get.snackbar(
          'success',
          'welcome!',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(VerifyForgetpass(phone: phone));
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        ' failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future<void> VerifyForgetpass_({
    required String phone,
    required String code,
    required int for_verifiy_account,
  }) async {
    try {
      isloading.value = true;
      bool success = await authService.VerifyForgetpass_(
        phone: phone,
        code: code,
        for_verifiy_account: for_verifiy_account,
      );
      if (success) {
        isloading.value = false;
        Get.snackbar(
          'otp successs',
          'welcome !',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(ResetPassword(phone: phone, code: code));
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'otp failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future<void> resetpass({
    required String phone,
    required String code,
    required String password,
    required String password_confirmation,
  }) async {
    try {
      isloading.value = true;
      bool success = await authService.resetpass(
        phone: phone,
        code: code,
        password: password,
        password_confirmation: password_confirmation,
      );
      if (success) {
        isloading.value = false;
        success_message.value = true;
        // Get.snackbar(
        //   'reset password successs',
        //   'welcome !',
        //   snackPosition: SnackPosition.BOTTOM,
        //   colorText: Colors.black,
        // );
        Get.off(NavigatorBottom());
      }
    } catch (e) {
      isloading.value = false;
      success_message.value = false;
      errorMess.value = e.toString();
      // Get.snackbar(
      //   'reset password failed',
      //   e.toString(),
      //   snackPosition: SnackPosition.BOTTOM,
      //   colorText: Colors.black,
      // );
    }
  }

  

  RxString errorMess = ''.obs;
  RxBool success_message = false.obs;
  Future<void> changePassword({
    required String old_password,
    required String new_password,
    required String new_password_confirmation,
  }) async {
    try {
      isloading.value = true;
      bool success = await authService.changPass(
        old_password: old_password,
        new_password: new_password,
        new_password_confirmation: new_password_confirmation,
      );
      if (success) {
        isloading.value = false;
        success_message.value = true;
        Get.offAll(LoginScreen());
        // Get.snackbar(
        //   'change password  successs',
        //   'welcome !',
        //   snackPosition: SnackPosition.BOTTOM,
        //   colorText: Colors.black,
        // );
      }
    } catch (e) {
      isloading.value = false;
      success_message.value = false;
      errorMess.value = e.toString();
      Get.offAll(LoginScreen());
    }
  }
}
