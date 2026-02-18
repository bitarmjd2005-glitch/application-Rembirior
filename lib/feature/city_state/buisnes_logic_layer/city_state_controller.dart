import 'package:final_project_tamkeen/feature/city_state/data_layer/module/city_state_class.dart';
import 'package:final_project_tamkeen/feature/auth/data_layer/source/auth_service.dart';
import 'package:final_project_tamkeen/feature/city_state/data_layer/source/city_state_service.dart';
import 'package:flutter/material.dart' hide State;
import 'package:get/get.dart';
import 'package:get/get_connect.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/instance_manager.dart';

class CityStateController extends GetxController {
  CityStateService cityStateService = CityStateService();
  RxBool isloadingCity = false.obs;
  RxBool isloadingState = false.obs;
  RxList<City> all_cities = <City>[].obs;
  RxList<City> filter_cities = <City>[].obs;
  RxList<State> states = <State>[].obs;
  @override
  void onInit() {
    super.onInit();
    fetchstates();
    fetchcities();
  }

  Future<void> fetchcities({String? state_id}) async {
    try {
      isloadingCity.value = true;
      all_cities.value = await cityStateService.getcity(state_id: state_id);
      isloadingCity.value = false;
    } catch (e) {
      isloadingCity.value = false;
      Get.snackbar(
        'fetch city failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloadingCity.value = false;
    }
  }

  Future<void> fetchstates({String? state_id, String? state_name}) async {
    try {
      isloadingState.value = true;
      states.value = await cityStateService.getstate();
      filter_cities.value = await cityStateService.getcity(state_id: state_id);
      isloadingState.value = false;
    } catch (e) {
      isloadingState.value = false;
      Get.snackbar(
        'fetch states failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloadingState.value = false;
    }
  }
}
