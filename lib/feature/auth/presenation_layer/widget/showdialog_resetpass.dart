import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/common/elevated_comp.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class ShowdialogResetpass extends StatelessWidget {
  ShowdialogResetpass({
    super.key,
    required this.formkey,
    required this.isload,
    required this.onpressedOK,
    required this.resetpass,
  });
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  var isload;
  VoidCallback onpressedOK;
  Future<void> resetpass;
  @override
  Widget build(BuildContext context) {
    return ElevatedComp(
      elevated_text: "Reset Password",
      onpressed: () {
        if (formkey.currentState!.validate()) {
          showDialog(
            context: context,
            barrierDismissible: true,
            barrierColor: const Color(0xff909090),
            builder: (context) {
              return Center(
                child: AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: EdgeInsets.zero,
                  content: Container(
                    height: MediaQuery.of(context).size.height * 0.29,
                    width: MediaQuery.of(context).size.width * 0.72,
                    padding: const EdgeInsets.all(26),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 26,
                      children: [
                        Obx(() {
                          if (isload)
                            return const CircularProgressIndicator();
                          else {
                            return SizedBox(height: 26);
                          }
                        }),
                        Text(
                          'Password Changed successfully',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(orange),
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        Text(
                          'Password Change complete! You can now log in with your new password.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff767676),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actionsPadding: const EdgeInsets.only(bottom: 16),
                  actionsAlignment: MainAxisAlignment.center,
                  actions: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: onpressedOK,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(orange),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        child: const Text('Ok', style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
          resetpass;
        }
      },
    );
    ;
  }
}
