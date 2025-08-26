import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';
import 'package:handy_bee_app/view/screens/otp_screen.dart';

class ForgetPasswordRequestScreen extends StatefulWidget {
  @override
  State<ForgetPasswordRequestScreen> createState() => _ForgetPasswordRequestScreenState();
}

class _ForgetPasswordRequestScreenState extends State<ForgetPasswordRequestScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  AuthContollers authContollers = Get.find();

  GlobalKey<FormState> key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.1),
        child: Form(
          key: key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "forgot_password_title".tr, // Forget Password
                  style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "forgot_password_subtitle".tr, // Enter your registered email...
                textAlign: TextAlign.center,
                style: AppTextStyles.simpleTextStyle(),
              ),
              const SizedBox(height: 30),
              CustomField(
                borderColor: AppColors.primaryColor,
                text: "email".tr, // Email
                controller: emailController,
                validator: (val) => val!.isEmpty ? "enter_email".tr : null, // Enter email
              ),
              const SizedBox(height: 20),
              Obx(() {
                return Center(
                  child: CustomButton(
                    isLoading: authContollers.otpRequestIsLoading.value,
                    textColor: AppColors.whiteColor,
                    name: "continue".tr, // Continue
                    onTap: () async {
                      if (key.currentState!.validate()) {
                        // API call logic
                        await authContollers.OtpRequestController(email: emailController.text).then((value) {
                          if (value == true) {
                            Get.off(() => OtpScreen(isForgetPassword: true));
                          }
                        });
                      }
                    },
                    isEnabled: true,
                  ),
                );
              }),
              const SizedBox(height: 15),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.off(() => LoginScreen());
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "remember_password".tr, // Remember password?
                      style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor),
                      children: [
                        TextSpan(text: "back_to".tr, style: AppTextStyles.simpleTextStyle()), // Back to
                        TextSpan(
                          text: "login".tr, // Log in
                          style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
