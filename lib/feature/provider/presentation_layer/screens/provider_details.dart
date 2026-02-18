import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/feature/city_state/buisnes_logic_layer/city_state_controller.dart';
import 'package:final_project_tamkeen/feature/navigat/buisnes_logic_layer/offer_controller.dart';
import 'package:final_project_tamkeen/feature/provider/buisnes_logic_layer/provider_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class ProviderDetails extends StatefulWidget {
  const ProviderDetails({super.key});

  @override
  State<ProviderDetails> createState() => _ProviderDetailsState();
}

class _ProviderDetailsState extends State<ProviderDetails> {
  RxInt selectedTab = 0.obs;
  //0 => details
  // 1 => gallery
  // 2 => offers
  List<String> tabText = ['Details', 'Gallery', 'Offers'];
  OfferController offerController = Get.put(OfferController());
  CityStateController cityStateController = Get.put(CityStateController());
  final ProviderController controller = Get.find();
  @override
  void initState() {
    super.initState();
    // _categoryControlled.fetchCategories();
    cityStateController.fetchstates();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        net: controller.selectedProvider.value!.image,
        height_cont_img: 0.15,
        column_img: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(back_icon),
            ),
          ],
        ),
        top: 0.3,
        height_cont: 0.8,
        child_cont: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              if (controller.isloading.value) {
                return CircularProgressIndicator();
              } else {
                return Text(
                  controller.selectedProvider.value!.provider_name,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                );
              }
            }),
            Row(
              children: [
                Spacer(),
                Text(
                  controller.selectedProvider.value!.shop_name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff3E4E2C),
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                SvgPicture.asset(car_machine_unactive),
                Text(
                  'tire ',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff959EB1),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              spacing: 10,
              children: [
                SvgPicture.asset(icone_state, color: Color(orange)),
                Text(
                  controller.selectedProvider.value!.address ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff2C371F),
                  ),
                ),
                SizedBox(width: 10),
                SvgPicture.asset(icone_building),
                // Text(
                //   cityStateController.states[1].name,
                //   style: TextStyle(
                //     fontSize: 14,
                //     fontWeight: FontWeight.w500,
                //     color: Color(0xff2C371F),
                  // ),
                // ),
                Obx(() {
  if (cityStateController.states.length > 1) {
    return Text(cityStateController.states[1].name);
  } else {
    return Text('');
  }
})
              ],
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.1,
              width: MediaQuery.of(context).size.width * 0.9,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: tabText.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      selectedTab.value = index;
                    },
                    child: Obx(() {
                      return Container(
                        alignment: Alignment.center,
                        // height: MediaQuery.of(context).size.height * 0.07,
                        height:8,
                        width: MediaQuery.of(context).size.width * 0.26,
                        margin: EdgeInsets.only(left: 10, right: 10),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: selectedTab.value == index
                              ? Color(orange)
                              : Color(0xffF1F1F1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          tabText[index],
                          // 'hi',
                          style: TextStyle(
                            fontSize: 18,
                            // color: Colors.black
                            color: selectedTab.value == index
                                ? Colors.white
                                : Color(0xff717171),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Obx(() {
              if (selectedTab.value == 0) {
                return details();
              } else if (selectedTab.value == 1) {
                return Container(color: Colors.black, height: 200, width: 200);
              } else {
                return offers();
              }
            }),
            SizedBox(height: 300),
          ],
        ),
      ),
    );
  }

  // Widget gallery() {
  //   return Column(
  //     spacing: 20,
  //     children: [
  //       Text('Gallery', style: TextStyle(fontSize: 22)),
  //       PageView.builder(
  //         // itemCount: controller.selectedProvider.value!.,
  //         itemCount: 3,
  //         itemBuilder: (context, index) {
  //           final p = controller.selectedProvider.value!;
  //           return Column(children: [Image.network(p.image), Text(p.provider_name)]);
  //         },
  //       ),
  //     ],
  //   );
  // }

  Widget details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        SizedBox(height: 10),
        Text(
          'description',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 22,
          ),
        ),
        Text(
          controller.selectedProvider.value!.description,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xff717171),
          ),
        ),
        SizedBox(
          height: 40,
          width: MediaQuery.of(context).size.width * 0.9,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: controller.selectedProvider.value!.name_tage.length,
            itemBuilder: (context, indextag) {
              // final tag = _providercontroller
              //     .providers[index]
              //     .name_tage[indextag];
              return Container(
                margin: EdgeInsets.all(2),
                width: 64,
                height: 20,
                decoration: BoxDecoration(
                  color: Color(0xffBFCBE3),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '# '),
                      TextSpan(
                        text: controller
                            .selectedProvider
                            .value!
                            .name_tage[indextag]
                            .name,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 10),
        Text('Contact Details', style: TextStyle(fontSize: 22)),
        SizedBox(height: 10),
        SizedBox(
          height: 50,
          width: 376,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Container(
                height: 40,
                margin: EdgeInsets.all(3),
                width: 140,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Row(
                    spacing: 10,
                    children: [
                      SvgPicture.asset(icone_phone),
                      Text(
                        'phone number',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 9,
                          color: Color(orange),
                        ),
                      ),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    side: BorderSide(color: Color(orange)),
                    backgroundColor: Color(0xffFFFFFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget offers() {
    return SizedBox(
      height: 500,
      width: MediaQuery.of(context).size.width * 0.9,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: MediaQuery.of(context).size.width * 0.05,
          mainAxisSpacing: MediaQuery.of(context).size.height * 0.025,
        ),
        itemCount: offerController.offers.length,
        itemBuilder: (context, index) {
          final offer = offerController.offers[index];
          return Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
            height: 201,
            width: MediaQuery.of(context).size.width * 0.44,
            child: Image.network(offer.image, fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}
