import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/measurement.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/becom_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';

class settingsscreen extends StatefulWidget {
  const settingsscreen({super.key});

  @override
  State<settingsscreen> createState() => _settingsscreenState();
}

class _settingsscreenState extends State<settingsscreen> {
  AuthControllor authControllor = Get.find<AuthControllor>();
  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Stack(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.35,
                  width: MediaQuery.of(context).size.width * 1,
                  child: Image.asset(background_app, fit: BoxFit.contain),
                ),

                Column(
                  spacing: details_addresses,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.07),
                    Container(
                      margin: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * (0),
                        left: MediaQuery.of(context).size.width * (0.05),
                      ),
                      width: MediaQuery.of(context).size.width * (0.9),
                      height: MediaQuery.of(context).size.height * 0.04,
                      child: Row(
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
                            text: 'Settings Page',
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
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                top: MediaQuery.of(context).size.height * 0.25,
              ),
              child: Container(
                padding: EdgeInsetsGeometry.only(
                  top: MediaQuery.of(context).size.height * 0.05,
                  left: MediaQuery.of(context).size.width * 0.03,
                  right: MediaQuery.of(context).size.width * 0.03,
                ),
                width: MediaQuery.of(context).size.width * 1,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff000000),
                      blurRadius: 8,
                      offset: Offset(0, -2),
                      spreadRadius: 0,
                    ),
                  ],
                  color: Color(0xffFBFCFE),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  spacing: 15,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 50),
                    Obx(() {
                      if (authControllor.isloading.value) {
                        return SizedBox(
                          height: 15,
                          width: 15,
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (authControllor.user.value == null) {
                        return Text('no profile');
                      }
                      final user = authControllor.user.value!;
                      return Column(
                        spacing: 15,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: user.first_name),
                                TextSpan(text: ' '),

                                TextSpan(text: user.last_name),
                              ],
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 24,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: user.city),
                                TextSpan(text: ' , '),

                                TextSpan(text: user.state),
                              ],
                              style: TextStyle(
                                color: Color(0xff111B2F),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),

                    SizedBox(
                      height: 42,
                      width: 161,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          side: BorderSide(color: Color(orange)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(7),
                          ),
                        ),
                        onPressed: () {
                          Get.toNamed(editProfile);
                        },
                        child: Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(orange),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Color(0xffDBE5FA)),
                        ),
                      ),
                      height: MediaQuery.of(context).size.height * 0.3,
                      width: MediaQuery.of(context).size.width * 0.92,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 7,
                        children: [
                          Text('About The App', style: TextStyle(fontSize: 22)),
                          Row(
                            children: [
                              SvgPicture.asset(privacy_icon),
                              SizedBox(width: 5),
                              Text(
                                'Privacy Policy',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff5A5A5A),
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Get.toNamed(privacy_policy);
                                },
                                icon: SvgPicture.asset(dropdownbtton),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(
                                customer_active,
                                color: Color(orange),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Become A Provider',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff5A5A5A),
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Get.to(BecomProvider());
                                },
                                icon: SvgPicture.asset(dropdownbtton),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(headphones_icon),
                              SizedBox(width: 5),
                              Text(
                                'Contact Us',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff5A5A5A),
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Get.toNamed(contact_us);
                                },
                                icon: SvgPicture.asset(dropdownbtton),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(aboutUs),
                              SizedBox(width: 5),
                              Text(
                                'About Us',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff5A5A5A),
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  showModalBottomSheet(
                                    backgroundColor: Color(0xffFFFFFF),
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
                                            0.3,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: 10,
                                          children: [
                                            Row(
                                              children: [
                                                Spacer(flex: 2),
                                                Text(
                                                  'About Us',
                                                  style: TextStyle(
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Spacer(),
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
                                            Text(
                                              'Welcome to our platform — your trusted space for connecting skilled service providers with customers who need them. We believe in making everyday life easier by helping people find reliable professionals for tasks like home maintenance, personal care, logistics, tutoring, and More...',
                                              style: TextStyle(fontSize: 12),
                                            ),
                                            SizedBox(
                                              height: 50,
                                              width: 376,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemCount: 4,
                                                shrinkWrap: true,
                                                // physics:
                                                //     NeverScrollableScrollPhysics(),
                                                itemBuilder: (context, index) {
                                                  return Container(
                                                    height: 40,
                                                    margin: EdgeInsets.all(3),
                                                    width: 120,
                                                    child: ElevatedButton(
                                                      onPressed: () {},
                                                      child: Row(
                                                        spacing: 10,
                                                        children: [
                                                          SvgPicture.asset(
                                                            icone_phone,
                                                          ),
                                                          Text(
                                                            'phone',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 9,
                                                              color: Color(
                                                                orange,
                                                              ),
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
                                icon: SvgPicture.asset(dropdownbtton),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height * 0.3,
                      width: MediaQuery.of(context).size.width * 0.92,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 7,
                        children: [
                          Text('Settings', style: TextStyle(fontSize: 22)),
                          Row(
                            children: [
                              SvgPicture.asset(icon_english),
                              SizedBox(width: 5),
                              Text(
                                'Language',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff5A5A5A),
                                ),
                              ),
                              Spacer(),
                              Text(
                                'English',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  showModalBottomSheet(
                                    backgroundColor: Color(0xffFFFFFF),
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: 10,
                                          children: [
                                            Row(
                                              children: [
                                                Spacer(flex: 2),
                                                Text(
                                                  'Language',
                                                  style: TextStyle(
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Spacer(),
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
                                            TextButton(
                                              onPressed: () {},
                                              child: Text('English'),
                                            ),
                                            TextButton(
                                              onPressed: () {},
                                              child: Text('Arabic'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                icon: SvgPicture.asset(dropdownbtton),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(lock, color: Color(orange)),
                              SizedBox(width: 5),
                              Text(
                                'Change Password',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff5A5A5A),
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Get.toNamed(chang_password);
                                },
                                icon: SvgPicture.asset(dropdownbtton),
                              ),
                            ],
                          ),
                          Obx(() {
                            return authControllor.isloading.value
                                ? Center(
                                    child: const CircularProgressIndicator(),
                                  )
                                : ElevatedComp(
                                    elevated_text: "logout",
                                    onpressed: () {
                                      authControllor.logout();
                                    },
                                  );
                          }),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            /////img profile
            Padding(
              padding: EdgeInsetsGeometry.only(
                top: MediaQuery.of(context).size.height * 0.2,
              ),
              child: Obx(() {
                if (authControllor.isloading.value) {
                  return const CircularProgressIndicator();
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
            ),
          ],
        ),
      ),
    );
  }
}
