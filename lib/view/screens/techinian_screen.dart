import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_circle.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
import 'package:handy_bee_app/view/screens/otp_screen.dart';

class BecomeTechnicianStepOne extends StatefulWidget {
  String email;
  BecomeTechnicianStepOne({super.key, required this.email});

  @override
  State<BecomeTechnicianStepOne> createState() => _BecomeTechnicianStepOneState();
}

class _BecomeTechnicianStepOneState extends State<BecomeTechnicianStepOne> {
  final TextEditingController fullNameCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController skillsCtrl = TextEditingController();
  AuthContollers authContollers = Get.find();

  String? selectedCategory;
  String? selectedSkill;

  final List<String> categories = ["plumbing".tr, "electrician".tr, "cleaning".tr, "carpentry".tr];

  GlobalKey<FormState> _globalKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _globalKey,
          child: SizedBox(
            height: mediaQuery.height,
            width: mediaQuery.width,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: mediaQuery.width * 0.06, vertical: mediaQuery.height * 0.02),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Step Indicator
                    Center(child: Text("step_1_of_3".tr)),

                    SizedBox(height: mediaQuery.height * 0.015.h),

                    OnboardingDots(currentIndex: 0),
                    SizedBox(height: mediaQuery.height * 0.035.h),
                    SizedBox(height: mediaQuery.height * 0.04),

                    /// Title
                    Center(child: Text("become_technician".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 20))),
                    SizedBox(height: mediaQuery.height * 0.03),

                    /// Input Fields
                    CustomField(
                      controller: fullNameCtrl,
                      text: "full_name".tr,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return "please_fill_field".tr;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: mediaQuery.height * 0.02),
                    CustomField(
                      controller: phoneCtrl,
                      text: "phone_placeholder".tr,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return "please_fill_field".tr;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: mediaQuery.height * 0.02),
                    CustomField(
                      controller: addressCtrl,
                      text: "address".tr,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return "please_fill_field".tr;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: mediaQuery.height * 0.02),

                    // CustomField(
                    //   controller: skillsCtrl,
                    //   text: "skills".tr,
                    //   validator: (value) {
                    //     if (value?.isEmpty ?? true) {
                    //       return "please_fill_field".tr;
                    //     }
                    //     return null;
                    //   },
                    // ),
                    CustomDropdown<String>(items: authContollers.skillsData.value!.data!.map((e) => e.name.toString()).toList(), value: selectedSkill, hint: "service_categories".tr, label: "Categories", onChanged: (val) => setState(() => selectedSkill = val), labelBuilder: (item) => item),

                    /// Dropdown
                    CustomDropdown<String>(items: authContollers.categoriesData.value!.data!.map((e) => e.name.toString()).toList(), value: selectedCategory, hint: "service_skills".tr, label: "Skills", onChanged: (val) => setState(() => selectedCategory = val), labelBuilder: (item) => item),

                    SizedBox(height: 30),

                    /// Continue Button
                    Obx(() {
                      return CustomButton(
                        isLoading: authContollers.technicianIsLoading.value,
                        name: "continue".tr,
                        textColor: AppColors.whiteColor,
                        onTap: () async {
                          if (_globalKey.currentState!.validate()) {
                            await authContollers.technicianRegisterController(fullName: fullNameCtrl.text, phoneNumber: phoneCtrl.text, skillId: selectedSkill.toString(), categoryId: selectedCategory.toString(), address: addressCtrl.text).then((value) {
                              if (value == true) {
                                authContollers.OtpRequestController(email: widget.email).then((value) {
                                  if (value == true) {
                                    Get.off(() => OtpScreen(isForgetPassword: false, email: widget.email));
                                  }
                                });
                              }
                            });
                          }
                        },
                      );
                    }),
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
