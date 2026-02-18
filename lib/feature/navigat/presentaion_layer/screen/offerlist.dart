import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/navigat/buisnes_logic_layer/offer_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

class Offerlist extends StatelessWidget {
  Offerlist({super.key});
  TextEditingController search_c = TextEditingController();
  OfferController offerController = Get.put(OfferController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        image: background_app,
        height_cont_img: 0.04,
        column_img: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(
                arrow_left,
                height: 20,
                width: 24,
                fit: BoxFit.scaleDown,
              ),
            ),
            Spacer(),
            TextAddress(text: 'Offers List', size: 24, weight: FontWeight.w500),
            Spacer(),
            IconButton(
              onPressed: () {
                Get.toNamed(notifcations);
              },
              icon: SvgPicture.asset(notification),
            ),
          ],
        ),
        top: 0.14,
        height_cont: 0.85,
        child_cont: Column(
          children: [
            TextfieldComp(
              controller: search_c,
              labelt: "Search..",
              colorlabeltext: gray_fateh,
              valid: (value) {},
              onChang: (val) {
                offerController.fetchoffer(name: val);
              },
              type: TextInputType.webSearch,
              prefixw: search_icone,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              width: MediaQuery.of(context).size.width * 0.9,
              child: Obx(() {
                if (offerController.isloading.value) {
                  return Center(child: const CircularProgressIndicator());
                } else {
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing:
                          MediaQuery.of(context).size.width * 0.05,
                      mainAxisSpacing:
                          MediaQuery.of(context).size.height * 0.025,
                    ),
                    itemCount: offerController.offers.length,
                    itemBuilder: (context, index) {
                      final offer = offerController.offers[index];
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        height: 201,
                        width: MediaQuery.of(context).size.width * 0.44,
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Container(
                              child: Image.network(
                                offer.image,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  height: 64,
                                  width: 190,
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(67, 58, 58, 165).withValues(alpha: 0.3),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      bottomLeft: Radius.circular(16),
                                    ),
                                  ),
                                ),

                                Row(
                                  spacing: 9,
                                  children: [
                                    Container(
                                      // width: 50,height: 44,
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.15,
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.05,
                                      // color: Color(0xffF1F1F1),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Image.network(
                                        offer.image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Text.rich(
                                      TextSpan(
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xffE6E8EE),
                                        ),
                                        children: [
                                          TextSpan(text: offer.providerName),
                                          TextSpan(text: ' Service'),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              }),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
