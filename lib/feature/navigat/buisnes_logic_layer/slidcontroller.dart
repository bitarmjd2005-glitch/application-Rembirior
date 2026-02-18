import 'package:final_project_tamkeen/feature/navigat/data_layer/module/slideModal.dart';
import 'package:final_project_tamkeen/feature/navigat/data_layer/source/slider_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get_storage/get_storage.dart';

class SliderController extends GetxController {
  final SliderService service = SliderService();
  RxList<SliderModel> sliders = <SliderModel>[].obs;
  RxBool isloading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSliders();
  }

  void fetchSliders() async {
    try {
      isloading.value = true;
      sliders.value = await service.getSliders();
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'fetch sliders failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloading.value = false;
    }
  }
}
