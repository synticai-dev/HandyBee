import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';

class RegistrationSuccessScreen extends StatelessWidget {
  final bool registration;
  RegistrationSuccessScreen({super.key, this.registration = true});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 60),
                const SizedBox(height: 20),

                // Title
                Text(registration ? 'registration_successful_title'.tr : "password_reset_successful_title".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 20), textAlign: TextAlign.center),

                const SizedBox(height: 10),

                // Subtitle
                Text(
                  registration ? 'registration_successful_subtitle'.tr : "password_reset_successful_subtitle".tr,
                  style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // Continue Button
                CustomButton(
                  name: 'continue'.tr,
                  onTap: () {
                    Get.off(() => LoginScreen());
                  },
                  isEnabled: true,
                  textColor: Colors.white,
                  color: AppColors.primaryColor,
                  width: size.width,
                ),

                const SizedBox(height: 15),

                // Back to login (only for password reset)
                registration
                    ? const SizedBox()
                    : GestureDetector(
                        onTap: () {
                          Get.off(() => LoginScreen());
                        },
                        child: Text("back_to_login".tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor)),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
