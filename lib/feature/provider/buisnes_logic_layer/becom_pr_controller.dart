import 'dart:io';

import 'package:final_project_tamkeen/feature/provider/data_layer/source/becom_provider_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class BecomProviderController extends GetxController {
  final BecomProviderService becomProviderService = BecomProviderService();
  RxBool isloading = false.obs;
  final box = GetStorage();
  Future<void> becomprovider({
    required String shopNameAr,
    required String shopNameEn,
    required String descriptionAr,
    required String descriptionEn,
    required int subCategoryId,
    required int cityId,
    required String providerName,
    required String socialValuewhats,
    required String socialValueinsta,
    required String socialValueface,
     File? image,
  }) async {
    try {
      isloading.value = true;
      bool success = await becomProviderService.becomProvider(
        token: box.read('token'),
        shopNameAr: shopNameAr,
        shopNameEn: shopNameEn,
        descriptionAr: descriptionAr,
        descriptionEn: descriptionEn,
        subCategoryId: subCategoryId,
        cityId: cityId,
        providerName: providerName,
        socialValuewhats: socialValuewhats,
        socialValueinsta: socialValueinsta,
        socialValueface: socialValueface,
        image: image,
      );
      if (success) {
        isloading.value = false;

        Get.snackbar(
          'become provider success',
          'welcome!',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        // Get.back();
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'become provider failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }
}
