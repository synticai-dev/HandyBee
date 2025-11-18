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
                      Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                      Expanded(
                        child: Center(
                          child: Text(
                            "support".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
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
                                  /// ✅ Job Dropdown
                                  CustomDropdown<int>(
                                    label: "",
                                    hint: "select_job".tr,
                                    items: authContollers.getJobsListData.value?.data.technicianJobs.map((job) => job.id).toList() ?? [],
                                    value: selectedJobId,
                                    onChanged: (val) {
                                      setState(() {
                                        selectedJobId = val;
                                      });
                                    },
                                    labelBuilder: (id) {
                                      final job = authContollers.getJobsListData.value?.data.technicianJobs.firstWhereOrNull((job) => job.id == id);
                                      return job?.name ?? "";
                                    },
                                  ),

                                  /// ✅ Issue Dropdown
                                  CustomDropdown<String>(
                                    label: "select_issue".tr,
                                    hint: "select_issue".tr,
                                    items: ["payment_issue".tr, "technician_issue".tr, "service_quality".tr, "app_technical_issue".tr, "other".tr],
                                    value: selectedIssue,
                                    onChanged: (val) {
                                      setState(() => selectedIssue = val);
                                    },
                                    labelBuilder: (item) => item,
                                  ),

                                  const SizedBox(height: 10),

                                  /// ✅ Image Upload
                                  Center(
                                    child: ImagePickerWidget(isSupportImage: true, imageSource: ImageSource.gallery, buttonText: "upload_file_for_proof".tr, buttonIcon: Icons.camera_alt),
                                  ),

                                  const SizedBox(height: 10),

                                  /// ✅ Description Field
                                  CustomField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "please_enter_description".tr;
                                      }
                                      return null;
                                    },
                                    controller: descriptionController,
                                    text: "describe_your_issue".tr,
                                    maxLine: 4,
                                    textColor: AppColors.blackColor54,
                                  ),

                                  const SizedBox(height: 10),

                                  /// ✅ Info Container
                                  Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryColor.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: AppColors.primaryColor),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("response_within_24_hours".tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor)),
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  /// ✅ Send Button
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
    final datePart = "${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}";
    final randomNumber = (random.nextInt(999) + 1).toString().padLeft(3, '0');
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
                Text(
                  'your_ticket_ref_number_is'.tr,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                ),
                const SizedBox(height: 10),
                Text(
                  generateTicketId(),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 100,
                  height: 35,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE58D2D),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: EdgeInsets.zero,
                      elevation: 0,
                    ),
                    onPressed: () {
                      Get.off(() => BottomNavScreen());
                    },
                    child: Text(
                      'okay'.tr,
                      style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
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
