import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:final_project_tamkeen/core/const/const_color.dart';
import 'package:final_project_tamkeen/core/const/const_icon.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/forget_pass.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/login_screen.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/becom_provider.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/register.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/verify_code.dart';
import 'package:final_project_tamkeen/feature/government/presentaion/government.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/home1page.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/offerlist.dart';
import 'package:final_project_tamkeen/feature/provider/presentation_layer/screens/provider.dart';
import 'package:final_project_tamkeen/feature/settings/presentaion_layer/screens/seetings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/state_manager.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';

class NavigatorBottom extends StatefulWidget {
  const NavigatorBottom({super.key});

  @override
  State<NavigatorBottom> createState() => _NavigatorBottomState();
}

class _NavigatorBottomState extends State<NavigatorBottom> {
  var currentIndex = 4;
  Color color_unactive_svg = Color(0xffBFCBE3);
  Color color_active_svg = Color(0xffFAF1FD);
  final List<Widget> _pages = [
    Home1page(),
    Offerlist(),
    provide(),
    Government(),
    settingsscreen(),
  ];
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _page, children: _pages),
      bottomNavigationBar: Material(
        elevation: 50,
        color: Colors.transparent,
        child: CurvedNavigationBar(
          key: _bottomNavigationKey,
          index: _page,

          items: [
            CurvedNavigationBarItem(
              child: SvgPicture.asset(
                _page == 0 ? home_active : home,
                color: _page == 1 ? color_active_svg :color_unactive_svg,
              ),
              label: _page == 0 ? 'Home' : '',
            ),

            CurvedNavigationBarItem(
              child: SvgPicture.asset(
                _page == 4 ? badge_unactive : badge_unactive,
                color: _page == 0 ?  color_active_svg :color_unactive_svg,
              
              ),
              label: _page == 1 ? 'offer' : '',
            ),
            CurvedNavigationBarItem(
              child: SvgPicture.asset(
                _page == 2 ? customer_active : customer_unactive,
                color: _page == 0 ?  color_active_svg :color_unactive_svg,
              
              ),
              label: _page == 2 ? 'Providers' : '',
            ),
            CurvedNavigationBarItem(
              child: SvgPicture.asset(
                _page == 3 ? government_active : government_unavtive,
                color: _page == 0 ?  color_active_svg :color_unactive_svg,
              
              ),
              label: _page == 3 ? 'Entities' : '',
            ),
            CurvedNavigationBarItem(
              child: SvgPicture.asset(_page==4?setting_active:setting,color: _page == 0 ?  color_active_svg :color_unactive_svg,
              ),
              
              label: _page == 4 ? 'Settings' : '',
            ),
          ],
          color:Color(orange),
          buttonBackgroundColor: Color(orange),
          backgroundColor: Colors.transparent,
          animationCurve: Curves.easeInOut,
          animationDuration: Duration(milliseconds: 600),
          onTap: (index) {
            setState(() {
              _page = index;
            });
          },
          letIndexChange: (index) => true,
        ),
      ),
      extendBody: true,
    );
  }
}
