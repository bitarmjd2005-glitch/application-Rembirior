import 'package:final_project_tamkeen/feature/contact_us/data_layer/contact_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class ContactController extends GetxController {
  RxBool isloading = false.obs;
  ContactService contactservice = ContactService();
  Future<void> contactUs({
    required String first_name,
    required String last_name,
    required String message,
    required String phone,
  }) async {
    try {
      isloading.value = true;
      bool success = await contactservice.contactus(
        first_name: first_name,
        last_name: last_name,
        message: message,
        phone: phone,
      );
      if (success) {
        isloading.value = false;
        Get.snackbar(
          'contact  successs',
          'welcome !',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        // Get.off(());
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'contact  failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }
}
