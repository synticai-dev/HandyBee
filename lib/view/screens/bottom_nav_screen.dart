// bottom_nav_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/main.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';

import 'package:handy_bee_app/controllers/utills/app_constant.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/controllers/utills/my_shared_preference.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/forgot_password_screen.dart';

class BottomNavScreen extends StatelessWidget {
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> pages = [MyHomePage(title: ""), MyHomePage(title: ""), MyHomePage(title: ""), MyHomePage(title: ""), MyHomePage(title: "")];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex.value,
          selectedLabelStyle: AppTextStyles.simpleTextStyle().copyWith(),
          unselectedLabelStyle: AppTextStyles.simpleTextStyle().copyWith(fontSize: 11),
          onTap: changeTabIndex,
          selectedItemColor: Color(0xff33A45D),
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/home.svg', color: selectedIndex.value == 0 ? Color(0xff33A45D) : null),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/challenges.svg', color: selectedIndex.value == 1 ? Color(0xff33A45D) : null),
              label: 'Challenges',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/sports.svg', color: selectedIndex.value == 2 ? Color(0xff33A45D) : null),
              label: 'Sports',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/donate.svg', color: selectedIndex.value == 3 ? Color(0xff33A45D) : null),
              label: 'Donate',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/balance.svg', color: selectedIndex.value == 4 ? Color(0xff33A45D) : null),
              label: 'Balance',
            ),
          ],
        ),
      ),
    );
  }
}
