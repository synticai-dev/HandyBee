//according to this widget am unable to access any image from camera
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatelessWidget {
  AuthContollers authController = Get.find();

  final ImageSource imageSource;
  final String buttonText;
  final IconData buttonIcon;
  bool isApplyJob = false;
  bool isFrontId = false;
  bool isBackId = false;
  bool isPoliceCertificate = false;
  bool isProfilePhoto = false;

  bool isCharacterCertificate = false;

  bool isPostJob = false;
  bool isWorkSubmission = false;

  bool isSupportImage = false;

  ImagePickerWidget({
    Key? key,
    this.isApplyJob = false,
    this.isSupportImage = false,
    required this.imageSource,
    required this.buttonText,
    required this.buttonIcon,
    this.isFrontId = false,
    this.isBackId = false,
    this.isCharacterCertificate = false,
    this.isPostJob = false,
    this.isWorkSubmission = false,
    this.isPoliceCertificate = false,
    this.isProfilePhoto = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    final Rx<File?> selectedImage = Rx<File?>(null);

    Future<void> pickImage() async {
      final pickedFile = await ImagePicker().pickImage(source: imageSource);
      if (pickedFile != null) {
        selectedImage.value = File(pickedFile.path);

        if (isWorkSubmission) {
          authController.workSubmissionImage.value = selectedImage.value!.path;
        }
        if (isSupportImage) {
          authController.supportImagePath.value = selectedImage.value!.path;
        }
        if (isApplyJob) {
          authController.applyImage.value = selectedImage.value!.path;
        }
        if (isProfilePhoto) {
          authController.profilePhoto.value = selectedImage.value!.path;
        }
        if (isPoliceCertificate) {
          authController.policeReport.value = selectedImage.value!.path;
        }
        if (isFrontId) {
          authController.idCardFront.value = selectedImage.value!.path;
        }
        if (isBackId) {
          authController.idCardBack.value = selectedImage.value!.path;
        }
        if (isCharacterCertificate) {
          authController.trainingCertificate.value = selectedImage.value!.path;
        }

        if (isPostJob) {
          authController.postJobImage.value = selectedImage.value!.path;
        }
        print("${authController.idCardFront.value}, ${authController.idCardBack.value}, ${authController.trainingCertificate.value}");
      }
    }

    return Obx(() {
      return selectedImage.value != null
          ? Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              height: mediaQuerySize.height * 0.2.h,
              width: mediaQuerySize.width * 0.7.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(image: FileImage(selectedImage.value!), fit: BoxFit.cover),
              ),
            )
          : GestureDetector(
              onTap: pickImage,
              child: Container(
                height: mediaQuerySize.height * 0.11.h,
                width: mediaQuerySize.width * 0.9.w,
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.07), borderRadius: BorderRadius.circular(10)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(buttonIcon, color: AppColors.shadowColor2),
                    const SizedBox(width: 8),
                    Text(buttonText, style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            );
    });
  }
}
