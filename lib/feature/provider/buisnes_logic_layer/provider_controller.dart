import 'package:final_project_tamkeen/feature/provider/data_layer/module/providers_class.dart';
import 'package:final_project_tamkeen/feature/provider/data_layer/source/providers_service.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/provider.dart';
import 'package:get/get.dart';

class ProviderController extends GetxController {
  RxBool isloading = false.obs;
  ProviderService _providersService = ProviderService();
  RxList<ProvidersClass> providers = <ProvidersClass>[].obs;
    RxString selectedId = ''.obs;
  Rxn<ProvidersClass> selectedProvider = Rxn<ProvidersClass>();
  @override
  void onInit() {
    super.onInit();
    fetchprovide();
  }
  void selectProvider(String id) {
    selectedId.value = id;
    selectedProvider.value =
        providers.firstWhere((e) => e.id == id);
  }
  Future<void> fetchprovide({String? name,int ? category_id}) async {
    isloading.value = true;
    providers.value = await _providersService.getproviderss(name: name,category_id:category_id);
    isloading.value = false;
  }
    // var state=selectedProvider.value!.status??0;

  void fetchstatus(){

  }
}
