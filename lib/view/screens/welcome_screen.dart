import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/language_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({super.key});

  final languageController = Get.find<LanguageController>();
  AuthContollers authContollers = Get.find();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// Top language switch
            Align(
              alignment: Alignment.topRight,
              child: Container(
                margin: EdgeInsets.all(size.width * 0.02),
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: !languageController.isEnglish.value ? BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(9)) : null,
                      child: GestureDetector(
                        onTap: () {
                          languageController.changeLanguage('ne', 'NP');
                          languageController.isEnglish.value = false;
                        },
                        child: Text("ने", style: AppTextStyles.boldTextStyle().copyWith(color: languageController.isEnglish.value ? AppColors.blackColor : AppColors.whiteColor, fontSize: 12)),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: languageController.isEnglish.value ? BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(20)) : null,
                      child: GestureDetector(
                        onTap: () {
                          languageController.changeLanguage('en', 'US');
                          languageController.isEnglish.value = true;
                        },
                        child: Text("EN", style: AppTextStyles.boldTextStyle().copyWith(color: languageController.isEnglish.value ? AppColors.whiteColor : AppColors.blackColor, fontSize: 12)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            /// Welcome text
            Text('welcome_title'.tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 25, color: AppColors.blueColor)),
            const SizedBox(height: 6),
            Text(
              'welcome_subtitle'.tr,
              style: AppTextStyles.simpleTextStyle().copyWith(color: Colors.grey[700], fontSize: 14, fontWeight: FontWeight.w500),
            ),

            SizedBox(height: size.height * 0.05),

            /// Log In Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.07),
              child: CustomButton(
                name: 'login'.tr,
                color: AppColors.blueColor, // Dark blue
                textColor: AppColors.whiteColor,
                borderRadius: 12,
                onTap: () {
                  Get.to(() => LoginScreen());
                },
              ),
            ),
            SizedBox(height: size.height * 0.02),

            /// Sign Up Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.07),
              child: CustomButton(
                name: 'signup'.tr,
                color: const Color(0xffF29F05), // Orange
                textColor: AppColors.whiteColor,
                borderRadius: 12,
                onTap: () => Get.to(() => CreateAccountScreen()),
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
