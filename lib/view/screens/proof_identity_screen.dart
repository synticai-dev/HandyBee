import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/circle_checkbox_text.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';

import 'preview_screen.dart';

class ProofIdentityScreen extends StatelessWidget {
  const ProofIdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    RxBool isChecked2 = true.obs;
    RxBool isChecked3 = true.obs;
    RxBool policeReport = false.obs;

    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.015, horizontal: mediaQuerySize.width * 0.05.w),
          child: Column(
            children: [
              ArrowBackButton(backgroundColor: Colors.black.withOpacity(0.07), arrowColor: AppColors.lightBlackColor),
              SizedBox(height: mediaQuerySize.height * 0.06.h),

              // Title
              Center(
                child: Text('proof_of_identity'.tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 20)),
              ),

              SizedBox(height: mediaQuerySize.height * 0.035.h),

              // Subtitle
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'select_document_type'.tr,
                  style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor),
                  textAlign: TextAlign.start,
                ),
              ),

              SizedBox(height: mediaQuerySize.height * 0.01.h),

              // Instruction
              Text(
                'choose_document_instruction'.tr,
                style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.shadowColor2, fontSize: 13),
                textAlign: TextAlign.start,
              ),

              SizedBox(height: mediaQuerySize.height * 0.02.h),

              // Options
              CircleCheckBox(text: 'national_id'.tr, isChecked: isChecked2.value),
              SizedBox(height: mediaQuerySize.height * 0.05.h),
              GestureDetector(
                onTap: () {
                  if (policeReport.value) {
                    policeReport.value = false;
                  } else {
                    policeReport.value = true;
                  }
                },
                child: Obx(() {
                  return CircleCheckBox(text: 'police_report'.tr, isChecked: policeReport.value);
                }),
              ),

              SizedBox(height: mediaQuerySize.height * 0.05.h),
              CircleCheckBox(text: 'training_certificate'.tr, isChecked: isChecked3.value),

              SizedBox(height: mediaQuerySize.height * 0.05.h),
              CircleCheckBox(text: 'profile_photo'.tr, isChecked: isChecked3.value),

              SizedBox(height: mediaQuerySize.height * 0.05.h),

              // Continue Button
              CustomButton(
                onTap: () {
                  if (isChecked2.value || isChecked3.value) {
                    Get.to(() => PreviewScreen(policeReport: policeReport.value));
                  }
                },
                name: 'continue'.tr,
                textColor: Colors.white,
              ),

              SizedBox(height: mediaQuerySize.height * 0.03.h),
            ],
          ),
        ),
      ),
    );
  }
}
