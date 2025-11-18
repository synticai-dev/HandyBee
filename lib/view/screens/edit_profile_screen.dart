import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/technician_profile_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/broadcast_screen.dart';
import 'package:handy_bee_app/view/screens/chat/chat_conversation.dart';
import 'package:handy_bee_app/view/screens/technician_bottom_nav_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:timeago/timeago.dart' as timeago;

class EditProfileScreen extends StatefulWidget {
  bool isTechnician;
  bool isUser;

  EditProfileScreen({super.key, required this.isTechnician, required this.isUser});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController namecontroller = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  AuthContollers authContollers = Get.find();
  Rx<File?> pickedImage = Rx<File?>(null);

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      pickedImage.value = File(file.path);
    }
  }

  @override
  void initState() {
    super.initState();
    widget.isTechnician ? namecontroller.text = authContollers.technicianDashboardData.value?.data.technician.name ?? "" : "";
    widget.isUser ? namecontroller.text = authContollers.userProfileData.value?.data?.name ?? "" : "";
    widget.isTechnician ? phoneController.text = authContollers.technicianDashboardData.value?.data.technician.phone ?? "" : "";
    widget.isUser ? phoneController.text = authContollers.userProfileData.value?.data?.phone ?? "" : "";
    widget.isTechnician ? cityController.text = authContollers.technicianDashboardData.value?.data.technician.address ?? "" : "";
    widget.isUser ? cityController.text = authContollers.userProfileData.value?.data?.city ?? "" : "";

    widget.isTechnician ? descriptionController.text = authContollers.technicianDashboardData.value?.data.technician.description ?? "" : "";

    callMethods();
  }

  callMethods() {}

  GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          height: size.height,
          width: size.width,
          color: AppColors.blueColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          child: Text(
                            "edit_profile".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),

              /// Body
              Expanded(
                child: Obx(() {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: authContollers.technicianProfileLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : SingleChildScrollView(
                            child: Form(
                              key: globalKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 1),

                                  /// Profile image
                                  Align(
                                    alignment: Alignment.center,
                                    child: Stack(
                                      children: [
                                        Obx(() {
                                          return Container(
                                            clipBehavior: Clip.antiAliasWithSaveLayer,
                                            height: 80,
                                            width: 80,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(color: Colors.black12),
                                            ),

                                            // Show picked image → else show network image
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(50),
                                              child: pickedImage.value != null
                                                  ? Image.file(pickedImage.value!, fit: BoxFit.cover)
                                                  : CachedNetworkImage(
                                                      imageUrl: widget.isTechnician
                                                          ? authContollers.technicianDashboardData.value?.data.technician.profileMedia ?? ""
                                                          : authContollers.userProfileData.value?.data?.media ?? "https://media.istockphoto.com/id/2212478721/vector/minimalistic-grey-silhouette-of-unidentified-man.jpg?s=612x612&w=0&k=20&c=Dw0xLhcc8a2opQYXMjqyTnNjRMmqMc860KUSvE5oAec=",
                                                      fit: BoxFit.cover,
                                                      placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                                      errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                    ),
                                            ),
                                          );
                                        }),

                                        Positioned(
                                          right: 0,
                                          bottom: 2,
                                          child: GestureDetector(
                                            onTap: () {
                                              pickImage();
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(3),
                                              decoration: BoxDecoration(color: Colors.black12, shape: BoxShape.circle),
                                              child: Icon(Icons.edit, size: 17),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  /// Name
                                  // Align(
                                  //   alignment: Alignment.center,
                                  //   child: Text(authContollers.userProfileData.value?.data?.name ?? "", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  // ),
                                  const SizedBox(height: 4),

                                  /// Jobs & rating
                                  const SizedBox(height: 16),

                                  Text(
                                    "name".tr, // Log in to your Account
                                    style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 12, height: 1.2),
                                  ),
                                  SizedBox(height: 25.h),

                                  /// Username/Email
                                  CustomField(
                                    controller: namecontroller,
                                    validator: (value) {
                                      if (value?.isEmpty ?? true) {
                                        return "please_fill_field".tr;
                                      }
                                      return null;
                                    },
                                    text: "Please update your name".tr,
                                    borderColor: Colors.orange,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    "phone".tr, // Log in to your Account
                                    style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 12, height: 1.2),
                                  ),
                                  SizedBox(height: 25.h),

                                  /// Username/Email
                                  CustomField(
                                    controller: phoneController,
                                    validator: (value) {
                                      if (value?.isEmpty ?? true) {
                                        return "please_fill_field".tr;
                                      }
                                      return null;
                                    },
                                    text: "please update your phone number",
                                    borderColor: Colors.orange,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    widget.isTechnician ? "address".tr : "city".tr, // Log in to your Account
                                    style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 12, height: 1.2),
                                  ),
                                  SizedBox(height: 25.h),

                                  /// Username/Email
                                  CustomField(
                                    controller: cityController,
                                    validator: (value) {
                                      if (value?.isEmpty ?? true) {
                                        return "please_fill_field".tr;
                                      }
                                      return null;
                                    },
                                    text: "Please update your address".tr,
                                    borderColor: Colors.orange,
                                  ),
                                  SizedBox(height: 16.h),
                                  widget.isTechnician
                                      ? Text(
                                          "description".tr, // Log in to your Account
                                          style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 12, height: 1.2),
                                        )
                                      : SizedBox(),
                                  SizedBox(height: widget.isTechnician ? 25.h : 0),

                                  /// Username/Email
                                  widget.isTechnician
                                      ? CustomField(
                                          maxLine: 3,
                                          controller: descriptionController,
                                          validator: (value) {
                                            if (widget.isTechnician) {
                                              if (value?.isEmpty ?? true) {
                                                return "please_fill_field".tr;
                                              }
                                              return null;
                                            } else {
                                              return null;
                                            }
                                          },
                                          text: "please update your description",
                                          borderColor: Colors.orange,
                                        )
                                      : SizedBox(),
                                  SizedBox(height: 25.h),

                                  Obx(() {
                                    return CustomButton(
                                      isLoading: authContollers.userUpdateProfileLoading.value || authContollers.technicianUpdateProfileLoading.value,
                                      onTap: () async {
                                        if (globalKey.currentState!.validate()) {
                                          if (widget.isTechnician) {
                                            await authContollers.technicianUpdateProfileController(name: namecontroller.text, media: pickedImage.value?.path ?? "", phone: phoneController.text, city: cityController.text, description: descriptionController.text).then((value) {
                                              if (value == true) {
                                                Get.offAll(() => TechnicianBottomNavScreen());
                                              }
                                            });
                                          } else {
                                            await authContollers.updateUserProfileController(name: namecontroller.text, media: pickedImage.value?.path ?? "", phone: phoneController.text, city: cityController.text).then((value) {
                                              if (value = true) {
                                                Get.offAll(() => BottomNavScreen());
                                              }
                                            });
                                          }
                                        }
                                      },

                                      name: "update".tr,
                                      textColor: Colors.white,
                                    );
                                  }),

                                  /// Response time
                                ],
                              ),
                            ),
                          ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
