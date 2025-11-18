import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/view_submission_model.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/file_preview_widget.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:intl/intl.dart';

class ViewStatusScreen extends StatefulWidget {
  String id;
  ViewStatusScreen({super.key, this.id = ""});

  @override
  State<ViewStatusScreen> createState() => _ViewStatusScreenState();
}

class _ViewStatusScreenState extends State<ViewStatusScreen> {
  final AuthContollers authContollers = Get.find();
  RxInt selectedIndex = 0.obs;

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
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: Center(
                        child: Text(
                          "view_status".tr,
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    Expanded(child: SizedBox()),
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

                    final description = authContollers.viewStatusData.value?.submission[selectedIndex.value]?.description ?? "";
                    List<Submission> submission = authContollers.viewStatusData.value?.submission ?? [];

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
                                      Text("job_timeline".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14)),
                                      const SizedBox(height: 12),
                                      Column(
                                        children: List.generate(submission.length, (index) {
                                          return GestureDetector(
                                            onTap: () {
                                              selectedIndex.value = index;
                                            },
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  children: [
                                                    const Icon(Icons.check_circle, color: Colors.green),
                                                    if (index != submission.length - 1) Container(width: 2, height: 30, color: Colors.grey.shade300),
                                                  ],
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Padding(
                                                    padding: EdgeInsets.only(top: 4),
                                                    child: Text('${submission[index].name} • ${DateFormat("MMM d • hh:mm a").format(submission[index].createdAt!)}', style: TextStyle(fontSize: 16, fontWeight: selectedIndex.value == index ? FontWeight.w600 : FontWeight.normal)),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        }),
                                      ),
                                      const SizedBox(height: 12),

                                      description == ""
                                          ? SizedBox()
                                          : // Description
                                            Container(
                                              width: size.width,
                                              decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                                child: Text(description, style: const TextStyle(fontSize: 14)),
                                              ),
                                            ),

                                      const SizedBox(height: 10),

                                      // File Preview
                                      submission[selectedIndex.value].submissionMedia == [] ? SizedBox() : _jobDescriptionCard(submission, selectedIndex.value),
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

  Widget _jobDescriptionCard(List<Submission> submissions, int index) {
    bool isVideo(String url) => url.endsWith('.mp4') || url.endsWith('.mov') || url.endsWith('.avi') || url.contains('video');
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(submissions[index].submissionMedia.length ?? 0, (subindex) {
                var mediaurl = submissions[index].submissionMedia[subindex];

                return GestureDetector(
                  onTap: () {
                    if (isVideo(mediaurl ?? "")) {
                      Get.to(() => VideoPlayerScreen(videoUrl: mediaurl ?? ""));
                    } else {
                      Get.to(() => ImageViewerScreen(imageUrl: mediaurl ?? ""));
                    }
                  },
                  child: !isVideo(mediaurl ?? "")
                      ? Container(
                          margin: EdgeInsets.only(right: 9),
                          height: MediaQuery.of(context).size.height * 0.3,
                          width: MediaQuery.of(context).size.width * 0.7,
                          decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(20),
                            child: CachedNetworkImage(
                              imageUrl: mediaurl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                            ),
                          ),
                        )
                      : isVideo(mediaurl ?? "")
                      ? const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 30))
                      : null,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
