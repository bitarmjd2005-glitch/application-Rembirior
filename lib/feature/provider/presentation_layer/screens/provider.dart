import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/common/dropdownbutton_comp.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/provider/buisnes_logic_layer/provider_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class provide extends StatelessWidget {
  provide({super.key});
  TextEditingController search_c = TextEditingController();
  ProviderController _providercontroller = Get.put(ProviderController());
  @override
  String? category;
  String? sub_category;
  String? state;
  String? city;
  String? tags;

  Widget build(BuildContext context) {
    return Scaffold(
      body: Comp_screen_stack(
        image: background_app,
        // h: 0.3,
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
            TextAddress(
              text: 'Service Provider',
              size: 24,
              weight: FontWeight.w500,
            ),
            Spacer(),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(notification),
            ),
          ],
        ),
        top: 0.14,
        height_cont: 0.85,
        child_cont: Container(
          child: Column(
            children: [
              TextfieldComp(
                controller: search_c,
                labelt: "Search..",
                colorlabeltext: gray_fateh,
                valid: (value) {},
                onChang: (val) {
                  _providercontroller.fetchprovide(name: val);
                },
                type: TextInputType.webSearch,
                prefixw: search_icone,
                suffixw:
                    // SizedBox(
                    //   height: 20,
                    //   width: 49,
                    //   child:
                    // Row(
                    //   children: [
                    IconButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Color(0xffFFFFFF),
                          builder: (context) {
                            return Container(
                              padding: EdgeInsets.only(
                                right: 22,
                                left: 22,
                                top: 30,
                                bottom: 39,
                              ),
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height * 0.51,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(40),
                                  topRight: Radius.circular(40),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        icon: SvgPicture.asset(close_icone),
                                      ),
                                      Spacer(),
                                      Text(
                                        'Filter',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Spacer(),
                                      TextButton(
                                        onPressed: () {},
                                        child: Text(
                                          'Reset',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Color(orange),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),


                                  //////////////                 filter
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.center,
                                  //   spacing:
                                  //       MediaQuery.of(context).size.width *
                                  //       0.05,
                                  //   children: [
                                  //     Column(
                                  //       crossAxisAlignment:
                                  //           CrossAxisAlignment.start,
                                  //       children: [
                                  //         Text(
                                  //           'Category',
                                  //           style: TextStyle(
                                  //             fontSize: 16,
                                  //             fontWeight: FontWeight.w500,
                                  //           ),
                                  //         ),
                                  //         DropdownbuttonComp(
                                  //           items: [
                                  //             DropdownMenuItem(
                                  //               child: Text('c1'),
                                  //               value: 1,
                                  //             ),
                                  //             DropdownMenuItem(
                                  //               child: Text('c2'),
                                  //               value: 2,
                                  //             ),
                                  //           ],
                                  //           onchange: (value) {
                                  //             value = category;
                                  //           },
                                  //           choice: category,
                                  //           labelText: 'none',
                                  //           icon_pre: category_icone,
                                  //           width: 0.41,
                                  //         ),
                                  //       ],
                                  //     ),
                                  //     Column(
                                  //       crossAxisAlignment:
                                  //           CrossAxisAlignment.start,
                                  //       children: [
                                  //         Text(
                                  //           'Sub Category',
                                  //           style: TextStyle(
                                  //             fontSize: 16,
                                  //             fontWeight: FontWeight.w500,
                                  //           ),
                                  //         ),
                                  //         DropdownbuttonComp(
                                  //           items: [
                                  //             DropdownMenuItem(
                                  //               child: Text('c1'),
                                  //               value: 1,
                                  //             ),
                                  //             DropdownMenuItem(
                                  //               child: Text('c2'),
                                  //               value: 2,
                                  //             ),
                                  //           ],
                                  //           onchange: (value) {
                                  //             value = category;
                                  //           },
                                  //           choice: sub_category,
                                  //           labelText: 'none',
                                  //           icon_pre: category_icone,
                                  //           width: 0.41,
                                  //         ),
                                  //       ],
                                  //     ),
                                  //   ],
                                  // ),
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.center,
                                  //   spacing:
                                  //       MediaQuery.of(context).size.width *
                                  //       0.05,
                                  //   children: [
                                  //     Column(
                                  //       crossAxisAlignment:
                                  //           CrossAxisAlignment.start,
                                  //       children: [
                                  //         Text(
                                  //           'State',
                                  //           style: TextStyle(
                                  //             fontSize: 16,
                                  //             fontWeight: FontWeight.w500,
                                  //           ),
                                  //         ),
                                  //         DropdownbuttonComp(
                                  //           items: [
                                  //             DropdownMenuItem(
                                  //               child: Text('c1'),
                                  //               value: 1,
                                  //             ),
                                  //             DropdownMenuItem(
                                  //               child: Text('c2'),
                                  //               value: 2,
                                  //             ),
                                  //           ],
                                  //           onchange: (value) {
                                  //             value = category;
                                  //           },
                                  //           choice: state,
                                  //           labelText: 'none',
                                  //           icon_pre: icone_state,
                                  //           width: 0.41,
                                  //         ),
                                  //       ],
                                  //     ),
                                  //     Column(
                                  //       crossAxisAlignment:
                                  //           CrossAxisAlignment.start,
                                  //       children: [
                                  //         Text(
                                  //           'City',
                                  //           style: TextStyle(
                                  //             fontSize: 16,
                                  //             fontWeight: FontWeight.w500,
                                  //           ),
                                  //         ),
                                  //         DropdownbuttonComp(
                                  //           items: [
                                  //             DropdownMenuItem(
                                  //               child: Text('c1'),
                                  //               value: 1,
                                  //             ),
                                  //             DropdownMenuItem(
                                  //               child: Text('c2'),
                                  //               value: 2,
                                  //             ),
                                  //           ],
                                  //           onchange: (value) {
                                  //             value = category;
                                  //           },
                                  //           choice: city,
                                  //           labelText: 'none',
                                  //           icon_pre: icone_building,
                                  //           width: 0.41,
                                  //         ),
                                  //       ],
                                  //     ),
                                  //   ],
                                  // ),
                                  // Text(
                                  //   'Tags',
                                  //   style: TextStyle(
                                  //     fontSize: 16,
                                  //     fontWeight: FontWeight.w500,
                                  //   ),
                                  // ),
                                  // DropdownbuttonComp(
                                  //   items: [
                                  //     DropdownMenuItem(
                                  //       child: Text('t1'),
                                  //       value: '1',
                                  //     ),
                                  //   ],
                                  //   onchange: (value) {
                                  //     value = tags;
                                  //   },
                                  //   width: 0.9,
                                  //   choice: tags,
                                  //   labelText: 'none',
                                  //   icon_pre: icone_building,
                                  // ),
                                  ElevatedComp(
                                    elevated_text: 'Apply Filters (2)',
                                    onpressed: () {},
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      icon: SvgPicture.asset(setting_sliders),
                    ),
                // IconButton(
                //   onPressed: () {},
                //   icon: SvgPicture.asset(icon_vectors_2),
                // ),
                //   ],
                // ),
                // ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                width: MediaQuery.of(context).size.width * 0.9,
                child: Obx(() {
                  if (_providercontroller.isloading.value) {
                    return Center(child: const CircularProgressIndicator());
                  } else {
                    return ListView.builder(
                      // shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: _providercontroller.providers.length,
                      itemBuilder: (context, index) {
                        final provider = _providercontroller.providers[index];
                        return Container(
                          height: MediaQuery.of(context).size.height * 0.13,
                          width: MediaQuery.of(context).size.width * 0.95,
                          margin: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            border: BoxBorder.all(
                              color: Color(0xffB0B0B0),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                margin: EdgeInsets.only(right: 8),
                                height: 100,
                                width: 110,
                                child: Image.network(
                                  provider.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(
                                height: 97,
                                width: 170,
                                child: Column(
                                  spacing:
                                      MediaQuery.of(context).size.height *
                                      0.008,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      provider.provider_name,
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff2C371F),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 20,
                                      width: 190,
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            eye,
                                            color: Color(orange),
                                          ),
                                          SizedBox(width: 3),
                                          Text.rich(
                                            TextSpan(
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xff717171),
                                              ),
                                              children: [
                                                TextSpan(text: provider.views),
                                                TextSpan(text: ' Views'),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 20,
                                      width: 170,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: _providercontroller.providers[index]
                                            .name_tage
                                            .length,
                                        itemBuilder: (context, indextag) {
                                          final tag = _providercontroller
                                              .providers[index]
                                              .name_tage[indextag];
                                          return Container(
                                            margin: EdgeInsets.all(2),
                                            width: 64,
                                            height: 20,
                                            decoration: BoxDecoration(
                                              color: Color(0xffBFCBE3),
                                              borderRadius:
                                                  BorderRadius.circular(2),
                                            ),
                                            child: Text.rich(
                                              TextSpan(
                                                children: [
                                                  TextSpan(text: '# '),
                                                  TextSpan(text: tag.name),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Icon(Icons.abc),
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.04,
                                width: MediaQuery.of(context).size.width * 0.08,
                                child: IconButton(
                                  onPressed: () {
                                    _providercontroller.selectProvider(
                                      provider.id,
                                    );
                                    print('leeeeeeengthhhhhhhh');
                                    print(_providercontroller.providers.length);
                                    Get.toNamed(providerDetails);
                                  },
                                  icon: SvgPicture.asset(angle_right),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                }),
              ),
              SizedBox(height: 500),
            ],
          ),
        ),
      ),
    );
  }
}
