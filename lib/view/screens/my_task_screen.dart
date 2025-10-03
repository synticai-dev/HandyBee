import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:handy_bee_app/view/commonWidgets/common_widgets.dart';
import 'package:handy_bee_app/view/screens/job_details.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:handy_bee_app/view/screens/view_status_screen.dart';
import 'package:intl/intl.dart';

class MyTaskScreen extends StatefulWidget {
  const MyTaskScreen({super.key});

  @override
  State<MyTaskScreen> createState() => _MyTaskScreenState();
}

class _MyTaskScreenState extends State<MyTaskScreen> {
  final AuthContollers authContollers = Get.find();
  int selectedIndex = 0; // Default selected tab

  final tabs = ["scheduled".tr, "completed".tr, "my_technicians".tr];

  PlatformFile? pickedFile;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4', 'pdf']);
    if (result != null) {
      setState(() => pickedFile = result.files.first);
    }
  }

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authContollers.getClientJobsController();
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
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                  child: Text(
                    "my_task".tr,
                    style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                  ),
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
                                      children: authContollers.clientJobsLoading.value
                                          ? [Center(child: CircularProgressIndicator(color: AppColors.primaryColor))]
                                          : authContollers.clientJobsData.value!.activeJobs.length < 1
                                          ? [Text("no_job_found".tr)]
                                          : List.generate(authContollers.clientJobsData.value?.activeJobs.length ?? 0, (index) {
                                              bool isWorkingJob = authContollers.clientJobsData.value?.activeJobs[index].status.toLowerCase() == "working";
                                              var data = authContollers.clientJobsData.value?.activeJobs;
                                              return CommonWidgets.CommonJobTemplete(
                                                secondButtonText: "view_details".tr,

                                                onTapUpdateStatus: () {
                                                  Get.to(() => JobDetailsScreen(isCustomer: true, jobId: (data?[index].id).toString()));
                                                },

                                                firstButtonText: isWorkingJob ? "view_status".tr : "view_bids".tr,
                                                title: data?[index].categoryName ?? "",
                                                time: '',
                                                mediaQuerySize: size,
                                                image: data?[index].media ?? "",
                                                status: data?[index].status ?? "",
                                                cash: DateFormat("MMM d, y • hh:mm a").format(data?[index].time ?? DateTime.now()).toString(),
                                                location: data?[index].city ?? "",
                                                price: (data?[index].budget ?? 0).toString(),
                                                firstButtonColor: AppColors.primaryColor,
                                                firstButtonTextColor: AppColors.whiteColor,
                                                onTapViewDetails: () {
                                                  if (isWorkingJob) {
                                                    Get.to(() => ViewStatusScreen(id: (data?[index].id).toString()));
                                                  } else {
                                                    Get.to(() => ViewBidsScreen(id: (data?[index].id ?? 0).toString()));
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
                                      children: authContollers.clientJobsLoading.value
                                          ? [Center(child: CircularProgressIndicator(color: AppColors.primaryColor))]
                                          : authContollers.clientJobsData.value!.completedJobs.length < 1
                                          ? [Text("no_job_found".tr)]
                                          : List.generate(authContollers.clientJobsData.value?.completedJobs.length ?? 0, (index) {
                                              var data = authContollers.clientJobsData.value?.completedJobs;
                                              return CommonWidgets.CommonJobTemplete(
                                                onTapUpdateStatus: () {
                                                  Get.to(() => JobDetailsScreen(isCustomer: true, jobId: (data?[index].id).toString()));
                                                },
                                                title: data?[index].categoryName ?? "",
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
                            ? Obx(() {
                                return SizedBox(
                                  child: authContollers.clientJobsLoading.value
                                      ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                                      : (authContollers.clientJobsData.value?.technicians.isEmpty ?? true)
                                      ? Center(child: Text("no_technician_found".tr))
                                      : ListView.builder(
                                          padding: const EdgeInsets.all(12),
                                          itemCount: authContollers.clientJobsData.value?.technicians.length ?? 0,
                                          itemBuilder: (_, i) {
                                            final tech = authContollers.clientJobsData.value?.technicians[i];

                                            return Card(
                                              color: Colors.white,
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                              margin: const EdgeInsets.only(bottom: 12),
                                              child: ListTile(
                                                contentPadding: const EdgeInsets.all(12),
                                                leading: ClipRRect(
                                                  borderRadius: BorderRadius.circular(24),
                                                  child: CachedNetworkImage(
                                                    imageUrl: tech?.profileMedia ?? "",
                                                    fit: BoxFit.cover,
                                                    placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                                    errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                  ),
                                                ),
                                                title: Text(
                                                  tech?.categoryName ?? "",
                                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                subtitle: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(tech?.name ?? "", maxLines: 1, overflow: TextOverflow.ellipsis),
                                                    const SizedBox(height: 4),
                                                    Row(
                                                      children: [
                                                        const Icon(Icons.star, size: 16, color: Colors.amber),
                                                        const SizedBox(width: 4),
                                                        Flexible(
                                                          child: Text("${tech?.rating ?? 0}  •  ${tech?.totalJobs ?? 0} ${"jobs".tr}", style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                trailing: OutlinedButton(
                                                  onPressed: () {},
                                                  style: OutlinedButton.styleFrom(
                                                    foregroundColor: Colors.orange,
                                                    side: const BorderSide(color: Colors.orange),
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                  ),
                                                  child: Text("rehire".tr, maxLines: 1, overflow: TextOverflow.ellipsis),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                );
                              })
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
