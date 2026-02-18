import 'package:final_project_tamkeen/feature/government/data_layer/module/government_class.dart';
import 'package:final_project_tamkeen/feature/government/data_layer/source/gov_service.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class GovController extends GetxController {
  RxList<GovernmentClass> govs = <GovernmentClass>[].obs;
  GovService govService=GovService();
  RxBool isloading = false.obs;
  @override
  void onInit() {
    super.onInit();
    fetchGov();
  }
  Future<void> fetchGov({String? name}) async {
    try{
    isloading.value =true;
    govs.value=await govService.getGov(name: name);
    isloading.value = false;
  }
  catch(e){
    isloading.value=false;
    Get.snackbar(
        'fetch government failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
  }
  }
}
