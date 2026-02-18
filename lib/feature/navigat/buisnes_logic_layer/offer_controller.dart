import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/navigat/data_layer/module/offer_class.dart';
import 'package:final_project_tamkeen/feature/navigat/data_layer/source/offer_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferController extends GetxController {
  final OfferService offerService = OfferService();
  RxList<OfferClass> offers = <OfferClass>[].obs;
  RxBool isloading = false.obs;
  @override
  void onInit() {
    super.onInit();
    fetchoffer();
  }

  void fetchoffer({String? name}) async {
    try {
      isloading.value = true;
      offers.value = await offerService.getoffer(name: name);
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'fetch offer failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloading.value = false;
    }
  }
}
