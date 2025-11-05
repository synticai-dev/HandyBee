import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
import 'package:handy_bee_app/view/commonWidgets/image_picker_widget.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:image_picker/image_picker.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final AuthContollers authContollers = Get.find();

  GlobalKey<FormState> globalKey = GlobalKey();
  TextEditingController descriptionController = TextEditingController();

  int? selectedJobId;
  String? selectedIssue;

  @override
  void initState() {
    super.initState();
    callMethods();
  }

  Future<void> callMethods() async {
    await authContollers.getJobsListController();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          height: size.height,
          width: size.width,
          color: AppColors.blueColor,
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                  child: Row(
                    children: [
                      Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                      Expanded(
                        flex: 5,
                        child: Text(
                          "Support",
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),

                /// Body
                Expanded(
                  child: Obx(() {
                    return Container(
                      width: size.width,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                      child: authContollers.getJobsLoading.value
                          ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                          : SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// ✅ FIXED DROPDOWN (Use Job ID instead of Job object)
                                  CustomDropdown<int>(
                                    label: "",
                                    hint: "Select Job",
                                    items: authContollers.getJobsListData.value?.data.technicianJobs.map((job) => job.id).toList() ?? [],
                                    value: selectedJobId,
                                    onChanged: (val) {
                                      setState(() {
                                        selectedJobId = val;

                                        print(selectedJobId);
                                      });
                                    },
                                    labelBuilder: (id) {
                                      final job = authContollers.getJobsListData.value?.data.technicianJobs.firstWhereOrNull((job) => job.id == id);
                                      return job?.name ?? "";
                                    },
                                  ),

                                  /// Issues dropdown
                                  CustomDropdown<String>(
                                    label: "Select Issue",
                                    hint: "Select Issue",
                                    items: const ["Payment Issue", "Technician Issue", "Service Quality", "App/Technical Issue", "Other"],
                                    value: selectedIssue,
                                    onChanged: (val) {
                                      setState(() => selectedIssue = val);
                                      print(selectedIssue);
                                    },
                                    labelBuilder: (item) => item,
                                  ),

                                  const SizedBox(height: 10),

                                  Center(
                                    child: ImagePickerWidget(isSupportImage: true, imageSource: ImageSource.gallery, buttonText: "Upload File for Proof", buttonIcon: Icons.camera_alt),
                                  ),
                                  const SizedBox(height: 10),

                                  CustomField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please enter description";
                                      }
                                      return null;
                                    },

                                    controller: descriptionController,
                                    text: "Describe your issue....",
                                    maxLine: 4,
                                    textColor: AppColors.blackColor54,
                                  ),

                                  const SizedBox(height: 10),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryColor.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: AppColors.primaryColor),
                                    ),

                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("Response within 24 hours. Resolution may vary based on issue type.", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor)),
                                    ),
                                  ),
                                  const SizedBox(height: 24),

                                  Obx(() {
                                    return CustomButton(
                                      isLoading: authContollers.requestChatSupportLoading.value,

                                      name: "send".tr,
                                      onTap: () async {
                                        if (globalKey.currentState!.validate()) {
                                          await authContollers.sendSupportRequestController(media: authContollers.supportImagePath.value, id: selectedJobId.toString(), reason: selectedIssue ?? "", message: descriptionController.text).then((value) {
                                            if (value == true) {
                                              showTicketDialog(context);
                                            }
                                          });
                                        }
                                      },
                                      color: AppColors.primaryColor,
                                      textColor: Colors.white,
                                      borderRadius: 12,
                                    );
                                  }),
                                  const SizedBox(height: 16),
                                ],
                              ),
                            ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String generateTicketId() {
    final now = DateTime.now();
    final random = Random();

    // Format date as yyyyMMdd
    final datePart = "${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}";

    // Generate random 3-digit number (like 001, 245, etc.)
    final randomNumber = (random.nextInt(999) + 1).toString().padLeft(3, '0');

    // Combine parts
    return "HB-$datePart-$randomNumber";
  }

  void showTicketDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 40),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Your Ticket Ref Number is',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                ),
                const SizedBox(height: 10),
                Text(
                  generateTicketId(),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 100,
                  height: 35,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFE58D2D),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: EdgeInsets.zero,
                      elevation: 0,
                    ),
                    onPressed: () {
                      Get.off(() => BottomNavScreen());
                    },
                    child: const Text(
                      'Okay',
                      style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
