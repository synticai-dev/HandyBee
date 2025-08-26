import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_circle.dart';
import 'package:handy_bee_app/view/commonWidgets/image_picker_widget.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';
import 'package:handy_bee_app/view/screens/registration_sucessfull.dart';
import 'package:image_picker/image_picker.dart';

class PreviewScreen extends StatelessWidget {
  final bool policeReport;

  PreviewScreen({super.key, required this.policeReport});

  final AuthContollers authContollers = Get.find();

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.08.w, vertical: mediaQuerySize.height * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ArrowBackButton(backgroundColor: AppColors.textFieldColor, arrowColor: AppColors.lightBlackColor),
                SizedBox(height: mediaQuerySize.height * 0.04.h),

                // Step
                Center(child: Text("step_2_of_3".tr)),

                SizedBox(height: mediaQuerySize.height * 0.015.h),

                OnboardingDots(currentIndex: 1),
                SizedBox(height: mediaQuerySize.height * 0.035.h),

                // Title
                Center(
                  child: Text(
                    'verify_your_document'.tr,
                    style: AppTextStyles.boldTextStyle().copyWith(color: AppColors.blueColor, fontWeight: FontWeight.w500),
                  ),
                ),

                SizedBox(height: mediaQuerySize.height * 0.007.h),

                // Instruction
                Center(
                  child: Text(
                    'upload_instruction'.tr,
                    style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: mediaQuerySize.height * 0.03.h),

                // National ID Front
                Text('id_front_side'.tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor, fontSize: 14)),
                SizedBox(height: mediaQuerySize.height * 0.02.h),

                Center(
                  child: ImagePickerWidget(isFrontId: true, imageSource: ImageSource.gallery, buttonText: "file_upload".tr, buttonIcon: Icons.upload_file),
                ),
                SizedBox(height: mediaQuerySize.height * 0.02.h),

                // National ID Back
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('id_back_side'.tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor, fontSize: 14)),
                ),
                SizedBox(height: mediaQuerySize.height * 0.02.h),
                Center(
                  child: ImagePickerWidget(isBackId: true, imageSource: ImageSource.gallery, buttonText: "file_upload".tr, buttonIcon: Icons.upload_file),
                ),

                SizedBox(height: mediaQuerySize.height * 0.02.h),

                // Character Certificate
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('training_certificate'.tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor, fontSize: 14)),
                ),
                SizedBox(height: mediaQuerySize.height * 0.02.h),

                Center(
                  child: ImagePickerWidget(isCharacterCertificate: true, imageSource: ImageSource.gallery, buttonText: "file_upload".tr, buttonIcon: Icons.upload_file),
                ),

                policeReport
                    ? SizedBox(
                        child: Column(
                          children: [
                            SizedBox(height: mediaQuerySize.height * 0.05.h),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text('police_report'.tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor, fontSize: 14)),
                            ),
                            SizedBox(height: mediaQuerySize.height * 0.02.h),
                            Center(
                              child: ImagePickerWidget(isPoliceCertificate: true, imageSource: ImageSource.gallery, buttonText: "file_upload".tr, buttonIcon: Icons.upload_file),
                            ),

                            SizedBox(height: mediaQuerySize.height * 0.02.h),
                          ],
                        ),
                      )
                    : SizedBox(),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('profile_photo'.tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.lightBlackColor, fontSize: 14)),
                ),
                SizedBox(height: mediaQuerySize.height * 0.02.h),
                Center(
                  child: ImagePickerWidget(isProfilePhoto: true, imageSource: ImageSource.gallery, buttonText: "file_upload".tr, buttonIcon: Icons.upload_file),
                ),

                SizedBox(height: mediaQuerySize.height * 0.05.h),

                // Upload Button
                Obx(() {
                  return CustomButton(
                    isLoading: authContollers.isDocumentVerificationLoading.value,
                    onTap: () {
                      authContollers
                          .documentVerificationController(reportMedia: authContollers.policeReport.value, certificateMedia: authContollers.trainingCertificate.value, profileMedia: authContollers.profilePhoto.value, idBack: authContollers.idCardBack.value, idFront: authContollers.idCardFront.value)
                          .then((value) {
                            if (value == true) {
                              return Get.offAll(() => RegistrationSuccessScreen(registration: true));
                            }
                          });
                    },
                    width: mediaQuerySize.width * 0.9.w,
                    textColor: Colors.white,
                    name: 'upload'.tr,
                  );
                }),

                SizedBox(height: mediaQuerySize.height * 0.08.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
