import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/job_details_model.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/screens/apply_for_job.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:intl/intl.dart';

class JobDetailsScreen extends StatefulWidget {
  String jobId;
  bool isWorking;
  final bool isbookingJob;
  final bool isPostedJob;
  final bool isTechnician;
  final bool isCustomer;

  JobDetailsScreen({super.key, this.isbookingJob = false, this.isPostedJob = false, this.isTechnician = false, this.isCustomer = false, this.jobId = "", this.isWorking = false});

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
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "job_details".tr,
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
                    final task = authContollers.jobDetailsData.value?.task;
                    if (task == null) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    // Customer view
                    if (widget.isCustomer) {
                      if (task.isBooking == 0) {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _customerJobDetail(task, size);
                      } else {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _customerBookedDetail(task);
                      }
                    }

                    // Technician view
                    if (widget.isTechnician) {
                      if (task.isBooking == 0) {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _technicianAvailableJob(task, size);
                      } else {
                        return authContollers.jobDetailsIsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor)) : _technicianBookedDetail(task);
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
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_topProfileCard(task), const SizedBox(height: 16), _jobDescriptionCard(task), SizedBox(height: 10), categoryCard(task), const SizedBox(height: 10), _budgetCard(task)]),
    );
  }

  Widget _customerBookedDetail(Task task) {
    return SingleChildScrollView(child: Column(children: [_topProfileCard(task), const SizedBox(height: 10), _packageCard(task), _addOnsCard(task), SizedBox(height: 10), categoryCard(task), _paymentSummaryCard(task)]));
  }

  Widget _technicianAvailableJob(Task task, Size size) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _topProfileCard(task),
          const SizedBox(height: 16),
          _jobDescriptionCard(task),
          const SizedBox(height: 10),
          categoryCard(task),
          SizedBox(height: 10),

          _budgetCard(task),
          const SizedBox(height: 10),
          widget.isWorking
              ? SizedBox()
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

  Widget _technicianBookedDetail(task) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _topProfileCard(task),
          const SizedBox(height: 16),
          _packageCard(task),
          _addOnsCard(task),
          _paymentSummaryCard(task),
          const SizedBox(height: 10),
          widget.isWorking ? SizedBox() : CustomButton(name: "accept".tr, textColor: Colors.white),
          const SizedBox(height: 10),
          widget.isWorking ? SizedBox() : CustomButton(name: "decline".tr, color: Colors.white, textColor: AppColors.primaryColor, borderColor: AppColors.primaryColor),
        ],
      ),
    );
  }

  /// ---------- Reusable Widgets ----------

  Widget _topProfileCard(Task task) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 24, backgroundImage: NetworkImage(task.client?.media ?? "")),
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

                    Expanded(
                      child: Text(" ${task.client?.name ?? ""}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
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

  Widget _jobDescriptionCard(task) {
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
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.3,
                    width: MediaQuery.of(context).size.width * 0.7,

                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: !isVideo(mediaurl ?? "") ? DecorationImage(image: NetworkImage(mediaurl ?? ""), fit: BoxFit.cover) : null,
                      color: Colors.grey.shade200,
                    ),
                    child: isVideo(mediaurl ?? "") ? const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 30)) : null,
                  ),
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
            Text("Customer Suggested Budget", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
            Text("Skill Requirements", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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

  Widget _addOnsCard(task) {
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
            Text("add_ons".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Column(
              children: List.generate(task.allAddons.length, (index) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(task.allAddons[index].name ?? ""), Text("Rs.${task.allAddons[index].amount ?? ""}")])),
            ),
          ],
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
