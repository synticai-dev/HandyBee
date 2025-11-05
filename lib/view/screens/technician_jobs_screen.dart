import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/technician_dashboard_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:handy_bee_app/view/commonWidgets/common_widgets.dart';
import 'package:handy_bee_app/view/screens/apply_for_job.dart';
import 'package:handy_bee_app/view/screens/job_details.dart';
import 'package:handy_bee_app/view/screens/update_technician_job_status.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:handy_bee_app/view/screens/view_status_screen.dart';
import 'package:intl/intl.dart';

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

  Rxn<List<ActiveJob>> activeJobs = Rxn<List<ActiveJob>>();
  Rxn<List<ActiveJob>> suggestionJobs = Rxn<List<ActiveJob>>();

  Rxn<List<ActiveJob>> completedJobs = Rxn<List<ActiveJob>>();

  callMethods() async {
    await authContollers.technicianDashboardController();
    activeJobs.value = authContollers.technicianDashboardData.value?.data.activeJobs;
    suggestionJobs.value = authContollers.technicianDashboardData.value?.data.suggestions;

    completedJobs.value = authContollers.technicianDashboardData.value?.data.completedJobs;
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
                                                  Get.to(() => JobDetailsScreen(isCustomer: true, jobId: (data?[index].id).toString()));
                                                },

                                                firstButtonText: isWorkingJob ? "update_status".tr : "view_bids".tr,
                                                title: data?[index].name ?? "",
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
                                                  Get.to(() => JobDetailsScreen(isCustomer: true, jobId: (data?[index].id).toString()));
                                                },
                                                title: data?[index].name ?? "",
                                                mediaQuerySize: size,
                                                secondButtonText: "view_details".tr,

                                                onTapViewDetails: () {
                                                  Get.to(() => JobDetailsScreen(isCustomer: true, jobId: (data?[index].id).toString()));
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
                            ? Center(child: Text("Broadcast section under development"))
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
}
