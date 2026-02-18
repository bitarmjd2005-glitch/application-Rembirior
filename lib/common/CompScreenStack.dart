import 'package:final_project_tamkeen/core/const/const_image.dart';
import 'package:final_project_tamkeen/core/const/measurement.dart';
import 'package:flutter/material.dart';

class Comp_screen_stack extends StatelessWidget {
  Comp_screen_stack({
    super.key,
     this.image,
    this.width_cont_img,
    required this.height_cont_img,
    this.margine_l_cont_img,
    required this.column_img,
    required this.top,
    this.padding_cont,
    required this.height_cont,
    this.color_cont,
    required this.child_cont,
    this.margine_t_cont_img,
    this.net
  });
  String ?image;
  String? net;
  Widget column_img;
  double? width_cont_img;
  double height_cont_img;
  double? margine_l_cont_img;
  double? margine_t_cont_img;
  double top;
  EdgeInsetsGeometry? padding_cont;
  double height_cont;
  int? color_cont;
  double? h;

  Widget child_cont;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * (0.35),
                width: MediaQuery.of(context).size.width * 1,
                child:
                (net != null && net!.isNotEmpty)
    ? Image.network(
        net!,
        fit: BoxFit.fill,
        errorBuilder: (context, error, stackTrace) {
          return Image.asset(
            image!,
            fit: BoxFit.contain,
          );
        },
      )
    : Image.asset(
        image!,
        fit: BoxFit.contain,
      ),
              ),

              Column(
                spacing: details_addresses,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  Container(
                    margin: EdgeInsets.only(
                      // top: MediaQuery.of(context).size.height * (margine_t_cont_img??0),
                      left:
                          MediaQuery.of(context).size.width *
                          (margine_l_cont_img ?? 0.05),
                    ),
                    width:
                        MediaQuery.of(context).size.width *
                        (width_cont_img ?? 0.9),
                    height:
                        MediaQuery.of(context).size.height * height_cont_img,
                    child: column_img,
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(
              top: MediaQuery.of(context).size.height * top,
            ),
            child: Container(
              padding:
                  padding_cont ??
                  EdgeInsetsGeometry.only(
                    // غيرت هون
                    top: MediaQuery.of(context).size.height * 0.05,
                    left: MediaQuery.of(context).size.width * 0.03,
                    right: MediaQuery.of(context).size.width * 0.03,
                  ),

              // height: MediaQuery.of(context).size.height * height_cont,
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
                color: Color(color_cont ?? 0xffFBFCFE),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: child_cont,
            ),
          ),
        ],
      ),
    );
  }
}
