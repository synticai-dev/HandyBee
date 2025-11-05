import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/reactivate_account.dart';
import 'package:handy_bee_app/view/screens/signup_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final RxBool rememberPassword = false.obs;

  final RxBool isPasswordObscured = true.obs;

  GlobalKey<FormState> formKey = GlobalKey();

  AuthContollers authContollers = Get.find();

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SizedBox(
            height: mediaQuerySize.height,
            width: mediaQuerySize.width,

            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: mediaQuerySize.height * 0.07),

                    /// Title
                    Text(
                      "login_title".tr, // Log in to your Account
                      style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 30, color: const Color(0xff1F4E79), height: 1.2),
                    ),
                    SizedBox(height: 25.h),

                    /// Username/Email
                    CustomField(
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return "please_fill_field".tr;
                        }
                        return null;
                      },
                      controller: emailController,
                      text: "username_email".tr,
                      borderColor: Colors.orange,
                    ),
                    SizedBox(height: 16.h),

                    /// Password
                    Obx(
                      () => CustomField(
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return "please_fill_field".tr;
                          }
                          return null;
                        },
                        controller: passwordController,
                        text: "password".tr,
                        isPasswordField: true,
                        isObscured: isPasswordObscured.value,
                        suffixIcon: IconButton(
                          icon: Icon(isPasswordObscured.value ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                          onPressed: () => isPasswordObscured.value = !isPasswordObscured.value,
                        ),
                        borderColor: Colors.orange,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    /// Remember & Forgot Password
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(
                          () => Row(
                            children: [
                              Checkbox(value: rememberPassword.value, activeColor: Colors.orange, onChanged: (val) => rememberPassword.value = val!),
                              Text("remember_password".tr),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.to(() => ForgetPasswordRequestScreen()),
                          child: Text(
                            "forgot_password".tr,
                            style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),

                    /// Sign in Button
                    Obx(() {
                      return CustomButton(
                        isLoading: authContollers.loginLoading.value,
                        name: "signin".tr,
                        color: Colors.orange,
                        textColor: Colors.white,
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            await authContollers.loginController(identifier: emailController.text, password: passwordController.text).then((value) {
                              if (value == true) {
                                if (authContollers.isActivate.value) {
                                  Get.off(() => BottomNavScreen());
                                } else {
                                  Get.off(() => ReactivateAccountScreen());
                                }
                              }
                            });
                          }
                          // Add login logic
                        },
                      );
                    }),
                    SizedBox(height: 20.h),

                    /// Create Account
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("new_user".tr),
                        GestureDetector(
                          onTap: () {
                            Get.off(() => CreateAccountScreen());
                          },
                          child: Text(
                            "create_account".tr,
                            style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
