import 'package:final_project_tamkeen/common/CompScreenStack.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/text_address.dart';
import 'package:final_project_tamkeen/feature/auth/buisned_logic_layer/auth_controllor.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:final_project_tamkeen/common/textfield_comp.dart';
import 'package:final_project_tamkeen/feature/contact_us/buisnes_logic_layer/contactcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  TextEditingController f_name_c = TextEditingController();
  TextEditingController l_name_c = TextEditingController();
  TextEditingController phone_c = TextEditingController();
  TextEditingController description_c = TextEditingController();
  final GlobalKey<FormState> form_key = GlobalKey<FormState>();
  ContactController contactController = Get.put(ContactController());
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
            TextAddress(text: 'Contact Us ', size: 24, weight: FontWeight.w500),
            Spacer(),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(notification),
            ),
          ],
        ),
        top: 0.2,
        height_cont: 0.9,
        child_cont: Form(
          key: form_key,
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextfieldComp(
                controller: f_name_c,
                // labelt: 'mhmoud',
                valid: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter your name';
                  }
                  if (value.length < 2) {
                    return 'your name must be more than 2 characters';
                  }
                  return null;
                },
                type: TextInputType.name,
                prefixw: icon_person,
              ),
              TextfieldComp(
                controller: l_name_c,
                labelt: '',
                valid: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter your name';
                  }
                  if (value.length < 2) {
                    return 'your name must be more than 2 characters';
                  }
                  return null;
                },
                type: TextInputType.name,
                prefixw: icon_person,
              ),
              TextfieldComp(
                controller: phone_c,
                labelt: 'name',
                valid: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter your phone';
                  }
                  if (value.length < 8) {
                    return 'your phone_number must be equal  10 characters';
                  }
                  return null;
                },
                type: TextInputType.number,
                prefixw: icone_phone,
              ),
              TextfieldComp(
                controller: description_c,
                labelt: 'Description...',
                valid: (value) {
                  return null;
                },
                type: TextInputType.text,
                prefixw: icon_person,
              ),
              Obx(() {
                return contactController.isloading.value
                    ? const CircularProgressIndicator()
                    : ElevatedComp(
                        elevated_text: "Send",
                        onpressed: () {
                          if (form_key.currentState!.validate()) {
                            contactController.contactUs(
                              first_name: f_name_c.text,
                              last_name: l_name_c.text,
                              message: description_c.text,
                              phone: phone_c.text,
                            );
                          }
                        },
                      );
              }),

              SizedBox(height: 300),
            ],
          ),
        ),
      ),
    );
  }
}
