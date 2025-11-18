import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/job_details_model.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/screens/apply_for_job.dart';
import 'package:handy_bee_app/view/screens/update_technician_job_status.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:handy_bee_app/view/screens/view_status_screen.dart';
import 'package:intl/intl.dart';

class JobDetailsScreen extends StatefulWidget {
  String jobId;
  bool isAlreadyApplied;

  bool isCompletedJob;

  bool isWorking;
  final bool isbookingJob;
  final bool isPostedJob;
  final bool isTechnician;
  final bool isCustomer;

  JobDetailsScreen({super.key, this.isbookingJob = false, this.isPostedJob = false, this.isTechnician = false, this.isCustomer = false, this.jobId = "", this.isWorking = false, this.isAlreadyApplied = false, this.isCompletedJob = false});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  AuthContollers authContollers = Get.find();

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authContollers.jobDetailsController(id: widget.jobId);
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
                          "job_details".tr,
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
                    final task = authContollers.jobDetailsData.value?.task;
                    if (task == null) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    // Customer view
                    if (widget.isCustomer) {
                      if (task.isBooking == 0) {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _customerJobDetail(task, size);
                      } else {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _customerBookedDetail(task, size);
                      }
                    }

                    // Technician view
                    if (widget.isTechnician) {
                      if (task.isBooking == 0) {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _technicianAvailableJob(task, size);
                      } else {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _technicianBookedDetail(task, size);
                      }
                    }

                    return const SizedBox();
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------- Widgets ----------

  Widget _customerJobDetail(Task task, Size size) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _topProfileCard(task, false),
          const SizedBox(height: 16),
          _jobDescriptionCard(task, size),
          SizedBox(height: 10),
          categoryCard(task),
          const SizedBox(height: 10),
          _budgetCard(task),
          SizedBox(height: 5),
          widget.isCompletedJob
              ? SizedBox()
              : CustomButton(
                  textColor: AppColors.whiteColor,
                  name: widget.isWorking ? "view_status".tr : "view_bids".tr,
                  onTap: () {
                    if (widget.isWorking) {
                      Get.to(() => ViewStatusScreen(id: widget.jobId));
                    } else {
                      Get.to(() => ViewBidsScreen(id: widget.jobId));
                    }
                  },
                ),
        ],
      ),
    );
  }

  Widget _customerBookedDetail(Task task, Size size) {
    return SingleChildScrollView(child: Column(children: [_topProfileCard(task, false), const SizedBox(height: 10), _packageCard(task), _addOnsCard(task, size), SizedBox(height: 10), categoryCard(task), _paymentSummaryCard(task)]));
  }

  Widget _technicianAvailableJob(Task task, Size size) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _topProfileCard(task, true),
          const SizedBox(height: 16),
          _jobDescriptionCard(task, size),
          const SizedBox(height: 10),
          categoryCard(task),
          SizedBox(height: 10),

          _budgetCard(task),
          const SizedBox(height: 10),
          widget.isAlreadyApplied
              ? SizedBox()
              : widget.isCompletedJob
              ? SizedBox()
              : widget.isWorking
              ? CustomButton(
                  name: "update_status".tr,
                  textColor: Colors.white,
                  onTap: () {
                    Get.to(() => UpdateTechnicianJobStatusScreen(id: (task.id ?? 0).toString()));
                  },
                )
              : CustomButton(
                  name: "apply".tr,
                  textColor: Colors.white,
                  onTap: () {
                    Get.to(() => ApplyForJobScreen(id: (task.id ?? 0).toString()));
                  },
                ),
        ],
      ),
    );
  }

  Widget _technicianBookedDetail(task, Size size) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _topProfileCard(task, true),
          const SizedBox(height: 16),
          _packageCard(task),
          _addOnsCard(task, size),
          _paymentSummaryCard(task),
          const SizedBox(height: 10),
          widget.isAlreadyApplied
              ? SizedBox()
              : widget.isCompletedJob
              ? SizedBox()
              : widget.isWorking
              ? CustomButton(
                  name: "update_status".tr,
                  textColor: Colors.white,
                  onTap: () {
                    Get.to(() => UpdateTechnicianJobStatusScreen(id: (task.id ?? 0).toString()));
                  },
                )
              : CustomButton(
                  name: "apply".tr,
                  textColor: Colors.white,
                  onTap: () {
                    Get.to(() => ApplyForJobScreen(id: (task.id ?? 0).toString()));
                  },
                ),
        ],
      ),
    );
  }

  /// ---------- Reusable Widgets ----------

  Widget _topProfileCard(Task task, bool isTechnician) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,

              border: Border.all(color: Colors.black12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: task.client?.media ?? "",
                fit: BoxFit.cover,
                placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
              ),
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5.0),
                        child: Text(
                          "${task.name ?? ""} ",
                          style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500, color: AppColors.blackColor, fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.person, size: 17, color: AppColors.amberColor),

                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              " ${task.client?.name ?? ""}",
                              style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12),
                            ),
                          ),
                          SizedBox(width: 2),
                          isTechnician ? Icon(Icons.verified, color: Colors.blue, size: 13) : SizedBox(),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.star, size: 17, color: AppColors.amberColor),

                    Expanded(
                      child: Text(" ${task.categoryName}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
                    ),
                  ],
                ),
                SizedBox(height: 2),

                // Row(
                //   children: [
                //     Expanded(
                //       child: Text(time ?? 'Tomarrow, 2:00 AM', style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
                //     ),
                //   ],
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on, size: 17, color: AppColors.amberColor),
                    Expanded(
                      child: Text(" ${task.city ?? 'Model Town'}", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
                    ),
                  ],
                ),
                SizedBox(height: 2),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.access_time, size: 17, color: AppColors.amberColor),
                    Expanded(
                      child: Text(" ${DateFormat("MMM d, yy • hh:mm a").format(task.createdAt ?? DateTime.now()) ?? "Cash"}", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
                    ),
                  ],
                ),

                // Text(task.categoryName ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                // Text(task.client.name ?? "", style: const TextStyle(color: Colors.grey)),
                // Row(
                //   children: [
                //     const Icon(Icons.location_on, color: Colors.amber, size: 16),
                //     const SizedBox(width: 4),
                //     Text(task.city ?? "", style: const TextStyle(color: Colors.grey)),
                //   ],
                // ),
                // Row(
                //   children: [
                //     const Icon(Icons.access_time, color: Colors.amber, size: 16),
                //     const SizedBox(width: 4),
                //     Text(DateFormat("MMM d, y • hh:mm a").format(task.time)),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobDescriptionCard(task, Size size) {
    bool isVideo(String url) => url.endsWith('.mp4') || url.endsWith('.mov') || url.endsWith('.avi') || url.contains('video');
    return Container(
      width: size.width,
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
              children: List.generate(task.taskMedia.length ?? 0, (index) {
                var mediaurl = task?.taskMedia[index].media;

                return GestureDetector(
                  onTap: () {
                    var mediaurl = task?.taskMedia[index].media;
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

          // ClipRRect(
          //   borderRadius: BorderRadius.circular(12),
          //   child: Image.network(task.media ?? "", height: 140, width: double.infinity, fit: BoxFit.cover),
          // ),
          const SizedBox(height: 10),
          Text("description".tr, style: AppTextStyles.boldTextStyle()),
          Text(task.description ?? "no_description".tr, style: AppTextStyles.simpleTextStyle()),
        ],
      ),
    );
  }

  Widget _budgetCard(task) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("customer_suggested_budget".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(task.categoryName ?? ""), Text("Rs.${task.budget ?? "0"}")]),
          ],
        ),
      ),
    );
  }

  Widget categoryCard(task) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("skill_requirements".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Row(mainAxisAlignment: MainAxisAlignment.start, children: [Text(task.categoryName ?? "")]),
          ],
        ),
      ),
    );
  }

  Widget _packageCard(task) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("package".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(task.taskPackages[0].name ?? ""), Text("Rs.${task.taskPackages[0].price ?? ""}")]),
          ],
        ),
      ),
    );
  }

  Widget _addOnsCard(task, Size size) {
    return SizedBox(
      width: size.width,
      child: Card(
        color: Colors.white,
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("add_ons".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Column(
                children: List.generate(task.allAddons.length, (index) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(task.allAddons[index].name ?? ""), Text("Rs.${task.allAddons[index].amount ?? ""}")])),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _paymentSummaryCard(task) {
    int addOnsTotal = task.allAddons.fold(0.0, (sum, item) => sum + (item.amount ?? 0.0)).toInt();
    int packagePrice = task.taskPackages[0].price ?? 0;
    int total = packagePrice + addOnsTotal;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("payment_summary".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("package".tr), Text("$packagePrice")]),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("add_ons".tr), Text("$addOnsTotal")]),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("total".tr), Text("$total")]),
          ],
        ),
      ),
    );
  }
}
