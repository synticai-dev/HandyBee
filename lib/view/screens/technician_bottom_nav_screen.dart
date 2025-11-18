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
import 'package:handy_bee_app/view/screens/chat/chat_conversation.dart';
import 'package:handy_bee_app/view/screens/chat/chat_inbox.dart';
import 'package:handy_bee_app/view/screens/forgot_password_screen.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/my_task_screen.dart';
import 'package:handy_bee_app/view/screens/post_job_screen.dart';
import 'package:handy_bee_app/view/screens/profile_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:handy_bee_app/view/screens/technician_homescreen.dart';
import 'package:handy_bee_app/view/screens/technician_jobs_screen.dart';

class TechnicianBottomNavScreen extends StatelessWidget {
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> pages = [TechnicianHomeScreen(), TechnicianJobsScreen(), ChatInbox(), ProfileScreen(isTechnician: true)];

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
          selectedItemColor: AppColors.blueColor,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/home_icon_hanybee.svg', color: selectedIndex.value == 0 ? AppColors.blueColor : Colors.grey),
              label: 'home'.tr,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/my_task.svg', color: selectedIndex.value == 1 ? AppColors.blueColor : null),
              label: 'my_task'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_outlined, color: selectedIndex.value == 2 ? AppColors.blueColor : null),
              label: 'chat'.tr,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/svgs/profile_icon.svg', color: selectedIndex.value == 3 ? AppColors.blueColor : null),
              label: 'profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
