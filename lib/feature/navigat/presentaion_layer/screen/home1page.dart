import 'dart:ffi';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/common/launcher_url.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/measurement.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/category/buisnes_layer/category_controlled.dart';
import 'package:final_project_tamkeen/feature/category/presentaion_layer/sub_category.dart';
import 'package:final_project_tamkeen/feature/government/data_layer/module/government_class.dart';
import 'package:final_project_tamkeen/feature/navigat/buisnes_logic_layer/offer_controller.dart';
import 'package:final_project_tamkeen/feature/navigat/buisnes_logic_layer/slidcontroller.dart';
import 'package:final_project_tamkeen/feature/notification/notification_screen.dart';
import 'package:final_project_tamkeen/feature/provider/buisnes_logic_layer/provider_controller.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/provider.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/provider_details.dart';
import 'package:final_project_tamkeen/feature/government/buisnes_logic_layer/gov_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Home1page extends StatefulWidget {
  const Home1page({super.key});

  @override
  State<Home1page> createState() => _Home1pageState();
}

class _Home1pageState extends State<Home1page> {
  ProviderController providercntroller = Get.put(ProviderController());
  AuthControllor authControllor = Get.put(AuthControllor());
  SliderController sliderController = Get.put(SliderController());
  CarouselController controller_carousel = CarouselController();
  TextEditingController search_c = TextEditingController();
  OfferController _offerController = Get.put(OfferController());
  GovController govController = Get.put(GovController());
  List<String> iconShowbottom_gov = [icone_phone, facebook, instagram];
  CategoryControlled _categoryControlled = Get.put(CategoryControlled());

  int currentslide = 0;
  @override
  // void initState() {
  //   super.initState();
  //   // _categoryControlled.fetchCategories();
  //   authControllor.fetchProfile();
  // }
  Widget build(BuildContext context) {
    final box = GetStorage();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Comp_screen_stack(
              image: background_app,
              height_cont_img: 0.06,
              column_img: Row(
                spacing: 11,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() {
                    if (authControllor.isloading.value) {
                      return Center(child: const CircularProgressIndicator());
                    }
                    return CircleAvatar(
                      backgroundImage:
                          authControllor.user.value?.image == null ||
                              authControllor.user.value!.image == ''
                          ? AssetImage(
                              'images/WhatsApp Image 2026-02-09 at 4.11.02 PM.jpeg',
                            )
                          : NetworkImage(authControllor.user.value!.image),

                      radius: 61,
                    );
                  }),
                  Obx(() {
                    if (authControllor.isloading.value) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (authControllor.user.value == null) {
                      return Text('not profile');
                    }
                    return Column(
                      // spacing: 3,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: authControllor.user.value!.first_name,
                              ),
                              TextSpan(text: ' '),
                              TextSpan(
                                text: authControllor.user.value!.last_name,
                              ),
                            ],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(grwh),
                            ),
                          ),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: authControllor.user.value!.state),
                              TextSpan(text: ' '),

                              TextSpan(text: authControllor.user.value!.city),
                            ],
                            style: TextStyle(
                              color: Color(0xffFBFCFE),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),

                  Spacer(),
                  IconButton(
                    onPressed: () {
                      Get.to(NotificationScreen());
                    },
                    icon: SvgPicture.asset(notification),
                  ),
                ],
              ),
              top: 0.19,
              height_cont: 0.85,
              child_cont: Column(
                spacing: 32,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 24,
                          ),
                          children: [
                            TextSpan(
                              text: 'Lets Find The ',
                              style: TextStyle(color: Colors.black),
                            ),
                            TextSpan(
                              text: "Perfect",
                              style: TextStyle(color: Color(orange)),
                            ),
                          ],
                        ),
                      ),
                      Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 24,
                          ),
                          children: [
                            TextSpan(
                              text: 'Service ',
                              style: TextStyle(color: Color(orange)),
                            ),
                            TextSpan(
                              text: 'Expert',
                              style: TextStyle(color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  TextfieldComp(
                    controller: search_c,
                    labelt: "Search..",
                    colorlabeltext: gray_fateh,
                    valid: (value) {},
                    type: TextInputType.webSearch,
                    prefixw: search_icone,
                    suffixw: IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(setting_sliders),
                    ),
                  ),
                  Obx(() {
                    if (sliderController.isloading.value) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return Column(
                      spacing: 10,
                      children: [
                        CarouselSlider.builder(
                          itemCount: sliderController.sliders.length,
                          itemBuilder: (context, index, realindex) {
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.network(
                                  sliderController.sliders[index].image,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            );
                          },
                          options: CarouselOptions(
                            height: MediaQuery.of(context).size.height * 0.22,
                            autoPlay: true,
                            onPageChanged: (index, reason) {
                              currentslide = index;
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            sliderController.sliders.length,
                            (index) => Container(
                              height: 9,
                              width: currentslide == index ? 30 : 11,
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                color: currentslide == index
                                    ? Color(orange)
                                    : const Color(0xffE1EAFB),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),

                  SizedBox(
                    width: 200,
                    // height: 200,
                    child: Row(
                      children: [
                        Text(
                          'Categories',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 22,
                          ),
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(category);
                          },
                          child: Text(
                            'Show All',
                            style: TextStyle(
                              color: Color(0xff8C3D00),
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.13,
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Obx(() {
                      if (_categoryControlled.isloading.value) {
                        return Center(child: const CircularProgressIndicator());
                      }
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categoryControlled.categories.length > 5
                            ? 5
                            : _categoryControlled.categories.length,
                        itemBuilder: (context, index) {
                          final elementCategory =
                              _categoryControlled.categories[index];
                          return InkWell(
                            onTap: () {
                              _categoryControlled.selectedCategoryId.value =
                                  elementCategory.id;
                              _categoryControlled.selectedCategoryname.value =
                                  elementCategory.name;
                              Get.to(SubCategory(category: elementCategory));
                            },
                            child: Container(
                              height: 89,
                              width: 76,
                              margin: EdgeInsets.all(5),
                              child: Column(
                                spacing: 5,
                                children: [
                                  CircleAvatar(
                                    radius: 30,
                                    backgroundColor: Color(0xffEAF0FC),
                                    child: SvgPicture.string(
                                      elementCategory.image,
                                      height: 32,
                                      width: 32,
                                      color: Color.fromARGB(255, 176, 196, 235),
                                    ),
                                  ),
                                  Text(
                                    elementCategory.name,
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 180, 196, 234),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.09,
                    child: Obx(() {
                      if (govController.isloading.value) {
                        return Center(child: const CircularProgressIndicator());
                      }
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: govController.govs.length > 3
                            ? 3
                            : govController.govs.length,
                        itemBuilder: (context, index) {
                          final gov = govController.govs[index];
                          return InkWell(
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.4,
                              height: MediaQuery.of(context).size.height * 0.06,
                              decoration: BoxDecoration(
                                color: Color(green),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.all(12),
                              margin: EdgeInsets.all(6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 2,
                                children: [
                                  // iconlistgreen[index],
                                  // Spacer(),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        'Ministry of ',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        gov.name,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  InkWell(
                                    onTap: () {
                                      LauncherUrll().openLink(
                                        'whatsapp',
                                        gov.socialName[index].link,
                                      );
                                    },
                                    child: SvgPicture.asset(
                                      whatsapp,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onTap: () {
                              showModalBottomSheet(
                                backgroundColor: Color(0xffFFFFFF),
                                isDismissible: true,
                                isScrollControlled: true,
                                showDragHandle: true,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(40),
                                  ),
                                ),
                                context: context,
                                builder: (context) {
                                  return Container(
                                    width: double.infinity,
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.25,
                                    child: Column(
                                      spacing: 16,
                                      children: [
                                        SizedBox(
                                          height: 45,
                                          width: 300,
                                          child: Row(
                                            children: [
                                              Spacer(),
                                              Center(
                                                child: Text(
                                                  gov.name,
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                  ),
                                                ),
                                              ),
                                              Spacer(),
                                              SizedBox(width: 40),
                                              IconButton(
                                                onPressed: () {
                                                  Get.back();
                                                },
                                                icon: SvgPicture.asset(
                                                  close_icone,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 50,
                                          width: 376,
                                          child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: gov.socialName.length,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              final socialItem =
                                                  gov.socialName[index];
                                              return Container(
                                                height: 40,
                                                margin: EdgeInsets.all(3),
                                                width: 120,
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    LauncherUrll().openLink(
                                                      socialItem.name,
                                                      socialItem.link,
                                                    );
                                                  },
                                                  child: Row(
                                                    spacing: 10,
                                                    children: [
                                                      SvgPicture.asset(
                                                        iconShowbottom_gov[index],
                                                      ),
                                                      Text(
                                                        gov
                                                            .socialName[index]
                                                            .name,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 9,
                                                          color: Color(orange),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  style: ElevatedButton.styleFrom(
                                                    side: BorderSide(
                                                      color: Color(orange),
                                                    ),
                                                    backgroundColor: Color(
                                                      0xffFFFFFF,
                                                    ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            7,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                      );
                    }),
                  ),
                  Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 22,
                      ),
                      children: [
                        TextSpan(
                          text: 'Best ',
                          style: TextStyle(color: Colors.black),
                        ),
                        TextSpan(
                          text: 'Offers',
                          style: TextStyle(color: Color(orange)),
                        ),
                        TextSpan(
                          text: ' just for you ',
                          style: TextStyle(color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 170,
                    width: 380,
                    child: Obx(() {
                      if (_offerController.isloading.value) {
                        return Center(child: const CircularProgressIndicator());
                      }
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _offerController.offers.length > 3
                            ? 3
                            : _offerController.offers.length,
                        itemBuilder: (context, index) {
                          final offer = _offerController.offers[index];
                          return Container(
                            height: 160,
                            width: MediaQuery.of(context).size.width * 0.32,
                            child: Image.network(
                              offer.image,
                              fit: BoxFit.contain,
                            ),
                          );
                        },
                      );
                    }),
                  ),
                  SizedBox(
                    width: 200,
                    // height: 200,
                    child: Row(
                      children: [
                        Text(
                          'Service Provider',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 22,
                          ),
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(offerList);
                          },
                          child: Text(
                            'Show All',
                            style: TextStyle(
                              color: Color(0xff8C3D00),
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Obx(() {
                    if (providercntroller.isloading.value) {
                      return Center(child: const CircularProgressIndicator());
                    } else {
                      return SizedBox(
                        height: 230,
                        // height: MediaQuery.of(context).size.height * 0.26,
                        width: MediaQuery.of(context).size.width * 0.42,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: providercntroller.providers.length > 3
                              ? 3
                              : providercntroller.providers.length,
                          itemBuilder: (context, index) {
                            final provide = providercntroller.providers[index];
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              margin: EdgeInsets.all(7),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 6,
                                children: [
                                  SizedBox(
                                    height: 131,
                                    width: 179,
                                    child: Image.network(provide.image),
                                  ),
                                  SizedBox(
                                    height: 24,
                                    width: 158,
                                    child: Row(
                                      children: [
                                        Text(provide.provider_name),
                                        Text('Service'),
                                        Spacer(),
                                        IconButton(
                                          onPressed: () {
                                            providercntroller.selectProvider(
                                              provide.id,
                                            );

                                            Get.toNamed(providerDetails);
                                          },

                                          icon: SvgPicture.asset(angle_right),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 89,
                                    height: 20,
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(eye),
                                        SizedBox(width: 5),
                                        Text.rich(
                                          TextSpan(
                                            style: TextStyle(
                                              color: Color(0xff717171),
                                            ),
                                            children: [
                                              TextSpan(text: provide.views),
                                              TextSpan(text: ' Views'),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                    width: 158,
                                    child: ListView.builder(
                                      itemCount: provide.name_tage.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, indextag) {
                                        final tag = provide.name_tage[indextag];
                                        return Container(
                                          margin: EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: Color(0xffBFCBE3),
                                            borderRadius: BorderRadius.circular(
                                              2,
                                            ),
                                          ),
                                          height: 20,
                                          width: index == 0 ? 34 : 55,
                                          child: Text(
                                            tag.name,
                                            style: TextStyle(fontSize: 12),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    }
                  }),
                  SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
