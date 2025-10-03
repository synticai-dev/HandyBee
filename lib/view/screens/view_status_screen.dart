import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/file_preview_widget.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';

class ViewStatusScreen extends StatefulWidget {
  String id;
  ViewStatusScreen({super.key, this.id = ""});

  @override
  State<ViewStatusScreen> createState() => _ViewStatusScreenState();
}

class _ViewStatusScreenState extends State<ViewStatusScreen> {
  final AuthContollers authContollers = Get.find();

  @override
  void initState() {
    super.initState();
    callMethods();
  }

  callMethods() async {
    await authContollers.viewSubmissionController(id: widget.id);
  }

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
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "view_status".tr,
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Obx(() {
                    final status = authContollers.viewStatusData.value?.data?.status ?? "";
                    final workstatus = authContollers.viewStatusData.value?.data?.workStatus ?? "";

                    final description = authContollers.viewStatusData.value?.data?.description ?? "";
                    final media = authContollers.viewStatusData.value?.data?.media ?? "";

                    return authContollers.viewSubmissionLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Status Message
                                      Text("status_message".trParams({"status": workstatus}), style: const TextStyle(fontSize: 14)),
                                      const SizedBox(height: 10),

                                      description == ""
                                          ? SizedBox()
                                          : // Description
                                            Container(
                                              decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                                child: Text(description, style: const TextStyle(fontSize: 14)),
                                              ),
                                            ),

                                      const SizedBox(height: 10),

                                      // File Preview
                                      media == "" ? SizedBox() : FilePreviewWidget(filePath: media, fileName: "requirements".tr, fileSizeKb: 867),

                                      const SizedBox(height: 10),

                                      // Approve Button
                                      status == "submitted"
                                          ? Obx(() {
                                              return CustomButton(
                                                isLoading: authContollers.approveSubmissionLoading.value,
                                                onTap: () async {
                                                  await authContollers.approveSubmissionController(id: (authContollers.viewStatusData.value?.data?.id ?? 0).toString()).then((value) {
                                                    if (value == true) {
                                                      Get.off(() => BottomNavScreen());
                                                    }
                                                  });
                                                },
                                                name: "approve_close_job".tr,
                                                textColor: Colors.white,
                                              );
                                            })
                                          : SizedBox(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
