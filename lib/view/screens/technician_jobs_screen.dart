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
import 'package:lottie/lottie.dart';

class TechnicianJobsScreen extends StatefulWidget {
  const TechnicianJobsScreen({super.key});

  @override
  State<TechnicianJobsScreen> createState() => _TechnicianJobsScreenState();
}

class _TechnicianJobsScreenState extends State<TechnicianJobsScreen> {
  final AuthContollers authContollers = Get.find();
  int selectedIndex = 0; // Default selected tab

  final tabs = ["scheduled".tr, "completed".tr, "broadcast_jobs".tr];

  PlatformFile? pickedFile;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4', 'pdf']);
    if (result != null) {
      setState(() => pickedFile = result.files.first);
    }
  }

  RxnInt selectedLoadingIndex = RxnInt();
  Rxn<List<ActiveJob>> activeJobs = Rxn<List<ActiveJob>>();
  Rxn<List<ActiveJob>> suggestionJobs = Rxn<List<ActiveJob>>();

  Rxn<List<ActiveJob>> completedJobs = Rxn<List<ActiveJob>>();

  callMethods() async {
    await authContollers.technicianDashboardController();
    activeJobs.value = authContollers.technicianDashboardData.value?.data.activeJobs;
    suggestionJobs.value = authContollers.technicianDashboardData.value?.data.suggestions;

    completedJobs.value = authContollers.technicianDashboardData.value?.data.completedJobs;
    // await authContollers.fetchCategoryData((authContollers.technicianDashboardData.value?.data.technician.categoryId ?? 0).toString());
    await authContollers.fetchCategoryData((authContollers.technicianDashboardData.value?.data.technician.categoryId ?? 0).toString());
    await authContollers.setUserOnlineStatus(true);
  }

  @override
  void initState() {
    callMethods();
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "jobs".tr,
                      style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                    ),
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
                  child: Column(
                    children: [
                      /// TabBar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                        child: Row(
                          children: List.generate(tabs.length, (index) {
                            final isSelected = selectedIndex == index;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => selectedIndex = index),
                                child: Container(
                                  height: 43,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(index == 0 ? 10 : 0), topLeft: Radius.circular(index == 0 ? 10 : 0), bottomRight: Radius.circular(index == 2 ? 10 : 0), topRight: Radius.circular(index == 2 ? 10 : 0)),
                                    color: isSelected ? const Color(0xFF1E4B7A) : Colors.white,
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: Text(
                                    tabs[index],
                                    style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                      /// Tab Views
                      Expanded(
                        child: selectedIndex == 0
                            ? Obx(() {
                                return Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: authContollers.technicianDashboardLoading.value
                                          ? [Center(child: CircularProgressIndicator(color: AppColors.primaryColor))]
                                          : (activeJobs.value?.length ?? 0) < 1
                                          ? [Text("no_job_found".tr)]
                                          : List.generate(activeJobs.value?.length ?? 0, (index) {
                                              bool isWorkingJob = activeJobs.value?[index].status.toLowerCase() == "working";
                                              var data = activeJobs.value;
                                              return CommonWidgets.CommonJobTemplete(
                                                category: data?[index].categoryName ?? "",
                                                secondButtonText: "view_details".tr,

                                                onTapUpdateStatus: () {
                                                  Get.to(() => JobDetailsScreen(isWorking: true, isTechnician: true, jobId: (data?[index].id).toString()));
                                                },

                                                firstButtonText: "update_status".tr,
                                                time: '',
                                                mediaQuerySize: size,
                                                image: data?[index].media ?? "",
                                                status: data?[index].status ?? "",
                                                cash: DateFormat("MMM d, yy • hh:mm a").format(data?[index].time ?? DateTime.now()).toString(),
                                                location: data?[index].city ?? "",
                                                price: (data?[index].budget ?? 0).toString(),
                                                firstButtonColor: AppColors.primaryColor,
                                                firstButtonTextColor: AppColors.whiteColor,
                                                onTapViewDetails: () {
                                                  if (isWorkingJob) {
                                                    Get.to(() => UpdateTechnicianJobStatusScreen(id: (data?[index].id).toString()));
                                                  } else {
                                                    Get.to(() => ApplyForJobScreen(id: (data?[index].id ?? 0).toString()));
                                                  }
                                                },
                                                secondButtonBorderColor: AppColors.primaryColor,
                                                secondButtonColor: AppColors.whiteColor,
                                                secondButtonTextColor: AppColors.primaryColor,
                                              );
                                            }),
                                    ),
                                  ),
                                );
                              })
                            : selectedIndex == 1
                            ? Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Obx(() {
                                  return SingleChildScrollView(
                                    child: Column(
                                      children: authContollers.technicianDashboardLoading.value
                                          ? [Center(child: CircularProgressIndicator(color: AppColors.primaryColor))]
                                          : (completedJobs.value?.length ?? 0) < 1
                                          ? [Text("no_job_found".tr)]
                                          : List.generate(completedJobs.value?.length ?? 0, (index) {
                                              var data = completedJobs.value;
                                              return CommonWidgets.CommonJobTemplete(
                                                category: data?[index].categoryName ?? "",
                                                onTapUpdateStatus: () {
                                                  Get.to(() => JobDetailsScreen(isTechnician: true, isCompletedJob: true, jobId: (data?[index].id).toString()));
                                                },
                                                title: data?[index].name ?? "",
                                                mediaQuerySize: size,
                                                secondButtonText: "view_details".tr,

                                                onTapViewDetails: () {
                                                  Get.to(() => JobDetailsScreen(isCompletedJob: true, isTechnician: true, jobId: (data?[index].id).toString()));
                                                },
                                                firstButtonText: "view_details".tr,
                                                isSecondIcon: false,

                                                image: data?[index].media ?? "",
                                                status: data?[index].status ?? "",
                                                cash: DateFormat("MMM d, y • hh:mm a").format(data?[index].time ?? DateTime.now()).toString(),
                                                location: data?[index].city ?? "",
                                                price: (data?[index].budget ?? 0).toString(),
                                                firstButtonColor: AppColors.primaryColor,
                                                firstButtonTextColor: AppColors.whiteColor,
                                                secondButtonBorderColor: AppColors.primaryColor,
                                                secondButtonColor: AppColors.whiteColor,
                                                secondButtonTextColor: AppColors.primaryColor,
                                              );
                                            }),
                                    ),
                                  );
                                }),
                              )
                            : selectedIndex == 2
                            ? SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Obx(() {
                                      return authContollers.categoryData.length < 1
                                          ? SizedBox(
                                              height: size.height * 0.65,
                                              width: size.width,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Center(
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(30.0),
                                                      child: Text(textAlign: TextAlign.center, "no_broadcast_jobs_found".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 15)),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          : Column(
                                              children: List.generate(authContollers.categoryData.length, (index) {
                                                var data = authContollers.categoryData.value.reversed.toList()[index];
                                                return Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: _jobCard(
                                                    title: data["name"],
                                                    category: data["category_name"],
                                                    location: data["city"],
                                                    time: DateFormat("MMM d, yy • hh:mm a").format(DateTime.parse(data["time"])),
                                                    price: data["budget"].toString(),
                                                    status: "",
                                                    statusColor: Colors.white,
                                                    actions: [
                                                      Obx(() {
                                                        return CustomButton(
                                                          isLoading: authContollers.applyForBroadCastJobLoading.value && selectedLoadingIndex == index ? true : false,
                                                          onTap: () async {
                                                            selectedLoadingIndex.value = index;
                                                            await authContollers.applyForBroadcastJobController(id: data["id"].toString());
                                                          },

                                                          name: "apply".tr,
                                                          textColor: Colors.white,
                                                          color: AppColors.primaryColor,
                                                        );
                                                      }),
                                                      CustomButton(
                                                        onTap: () {
                                                          Get.to(() => JobDetailsScreen(isTechnician: true, jobId: (data["id"] ?? 0).toString()));
                                                        },
                                                        name: "view_details".tr,
                                                        textColor: AppColors.primaryColor,
                                                        color: Colors.white,
                                                        borderColor: AppColors.primaryColor,
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }),
                                            );
                                    }),
                                  ],
                                ),
                              )
                            : const SizedBox(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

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



// Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Center(
//                                     child: Padding(padding: const EdgeInsets.all(70), child: Lottie.asset('assets/animations/Find people.json')),
//                                   ),
//                                 ],
//                               )