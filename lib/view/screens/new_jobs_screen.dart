import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/technician_dashboard_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:handy_bee_app/view/commonWidgets/common_widgets.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/apply_for_job.dart';
import 'package:handy_bee_app/view/screens/job_details.dart';
import 'package:handy_bee_app/view/screens/update_technician_job_status.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:handy_bee_app/view/screens/view_status_screen.dart';
import 'package:intl/intl.dart';

class NewJobsTechnicianScreen extends StatefulWidget {
  List<ActiveJob> activeJobs;
  bool isNewJobs;

  List<ActiveJob> newJobs;

  NewJobsTechnicianScreen({super.key, required this.activeJobs, required this.newJobs, this.isNewJobs = false});

  @override
  State<NewJobsTechnicianScreen> createState() => _NewJobsTechnicianScreenState();
}

class _NewJobsTechnicianScreenState extends State<NewJobsTechnicianScreen> {
  final AuthContollers authContollers = Get.find();

  callMethods() async {}

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.blueColor,
        body: SafeArea(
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
                          "new_jobs".tr,
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),

              /// Body with Tabs
              Expanded(
                child: Container(
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: List.generate(widget.isNewJobs ? widget.newJobs.length : widget.activeJobs.length, (index) {
                          return widget.isNewJobs
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                                  child: _jobCard(
                                    category: widget.newJobs[index].categoryName ?? "",
                                    title: widget.newJobs[index].name ?? "",
                                    location: widget.newJobs[index].city ?? "",
                                    time: DateFormat("MMM d, y • hh:mm a").format(widget.newJobs[index].time ?? DateTime.now()),
                                    price: "Rs.${widget.newJobs[index].budget}",
                                    status: widget.newJobs[index].status ?? "",
                                    statusColor: Colors.orange,
                                    actions: [
                                      CustomButton(
                                        onTap: () {
                                          Get.to(() => ApplyForJobScreen(id: (widget.newJobs[index].id ?? 0).toString()));
                                        },

                                        name: "bid_job".tr,
                                        textColor: Colors.white,
                                      ),
                                      CustomButton(
                                        onTap: () {
                                          Get.to(() => JobDetailsScreen(isTechnician: true, jobId: (widget.newJobs[index].id ?? 0).toString()));
                                        },
                                        name: "view_details".tr,
                                        textColor: AppColors.primaryColor,
                                        color: Colors.white,
                                        borderColor: AppColors.primaryColor,
                                      ),
                                    ],
                                  ),
                                )
                              : _jobCard(
                                  category: widget.activeJobs[index].categoryName ?? "",
                                  title: widget.activeJobs[index].name ?? "",
                                  location: widget.activeJobs[index].city ?? "",
                                  time: DateFormat("MMM d, y • hh:mm a").format(widget.activeJobs[index].time ?? DateTime.now()),
                                  price: "Rs.${widget.activeJobs[index].budget}",
                                  status: widget.activeJobs[index].status ?? "",
                                  statusColor: Colors.orange,
                                  actions: [
                                    CustomButton(
                                      onTap: () {
                                        Get.to(() => UpdateTechnicianJobStatusScreen(id: (widget.activeJobs[index].id ?? 0).toString()));
                                      },
                                      name: "update_status".tr,
                                      textColor: Colors.white,
                                    ),
                                    CustomButton(
                                      onTap: () {
                                        Get.to(() => JobDetailsScreen(isTechnician: true, jobId: (widget.activeJobs[index].id ?? 0).toString()));
                                      },

                                      name: "view_details".tr,
                                      textColor: AppColors.primaryColor,
                                      color: Colors.white,
                                      borderColor: AppColors.primaryColor,
                                    ),
                                  ],
                                );
                        }),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _jobCard({required String title, required String location, required String time, required String price, required String status, required Color statusColor, required List<Widget> actions}) {
  //   return Container(
  //     padding: const EdgeInsets.all(12),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0, 2))],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Title + Status
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
  //             Container(
  //               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //               decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
  //               child: Text(status, style: TextStyle(color: statusColor, fontSize: 12)),
  //             ),
  //           ],
  //         ),
  //         const SizedBox(height: 4),
  //         Text(location),
  //         Text(time),
  //         const SizedBox(height: 6),
  //         Text(price, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
  //         const SizedBox(height: 8),

  //         // Action buttons
  //         Row(
  //           children: actions
  //               .map(
  //                 (btn) => Expanded(
  //                   child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: btn),
  //                 ),
  //               )
  //               .toList(),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _jobCard({required String title, required String category, required String location, required String time, required String price, required String status, required Color statusColor, required List<Widget> actions}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Text(
                    "${title ?? ""} ",
                    style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500, color: AppColors.blackColor, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),

          Row(
            children: [
              Icon(Icons.star, size: 17, color: AppColors.amberColor),

              Expanded(
                child: Text(" ${category}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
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
                child: Text(" ${location ?? 'Model Town'}", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
              ),
            ],
          ),
          SizedBox(height: 2),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.access_time, size: 17, color: AppColors.amberColor),
              Expanded(
                child: Text(" ${time ?? "Cash"}", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
              ),
            ],
          ),
          SizedBox(height: 2),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.attach_money_rounded, size: 17, color: AppColors.amberColor),
              Expanded(
                child: Text(" ${price ?? "Cash"}", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
              ),
            ],
          ),
          SizedBox(height: 10),

          // Title + Status
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          //     Container(
          //       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          //       decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          //       child: Text(status, style: TextStyle(color: statusColor, fontSize: 12)),
          //     ),
          //   ],
          // ),
          // const SizedBox(height: 4),
          // Text(location),
          // Text(time),
          // const SizedBox(height: 6),
          // Text(price, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          // const SizedBox(height: 8),

          // // Action buttons
          Row(
            children: actions
                .map(
                  (btn) => Expanded(
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: btn),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
