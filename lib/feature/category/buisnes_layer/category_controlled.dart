import 'package:final_project_tamkeen/feature/category/data_layer/module/category_class.dart';
import 'package:final_project_tamkeen/feature/category/data_layer/source/category_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryControlled extends GetxController {
  RxBool isloading = false.obs;
  RxBool isloadingSub = false.obs;
  CategoryService _categoryService = CategoryService();
  RxList<CategoryClass> categories = <CategoryClass>[].obs;
  RxList<SubCategoryClass> subCategories_L = <SubCategoryClass>[].obs;
  RxList<SubCategoryClass> subList = <SubCategoryClass>[].obs;

  RxString selectedCategoryId = ''.obs;
  RxString selectedCategoryname = ''.obs;
  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  void fetchCategories({String? namecategory}) async {
    try {
      isloading.value = true;
      categories.value = await _categoryService.getCategory(
        nameCategory: namecategory,
      );
      isloading.value = false;
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'fetch categories failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloading.value = false;
    }
  }

  Future<void> fetch_sub_filter({String? cat_id}) async {
    try {
      isloadingSub.value = true;
      categories.value = await _categoryService.getCategory(); //fetch category
      subList.value = await _categoryService.getSubCategoryy(
        id: cat_id,
      ); //filter
      isloadingSub.value = false;
    } catch (e) {
      isloadingSub.value = false;
      Get.snackbar(
        'fetch subcategory failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloadingSub.value = false;
    }
  }

  void fetchSub({String? name}) async {
    try {
      isloadingSub.value = true;
      subCategories_L.value = await _categoryService.getSubCategory(
        id: selectedCategoryId.value,
        name: name,
      );
      isloadingSub.value = false;
    } catch (e) {
      isloadingSub.value = false;
      Get.snackbar(
        'fetch subcategories failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    } finally {
      isloadingSub.value = false;
    }
  }
}
