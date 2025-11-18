import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/technician_dashboard_model.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/apply_for_job.dart';
import 'package:handy_bee_app/view/screens/job_details.dart';
import 'package:handy_bee_app/view/screens/new_jobs_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/update_technician_job_status.dart';
import 'package:intl/intl.dart';

class TechnicianHomeScreen extends StatefulWidget {
  const TechnicianHomeScreen({super.key});

  @override
  State<TechnicianHomeScreen> createState() => _TechnicianHomeScreenState();
}

class _TechnicianHomeScreenState extends State<TechnicianHomeScreen> {
  final AuthContollers authContollers = Get.find();
  Rxn<Technician> technicianData = Rxn<Technician>();

  Rxn<List<ActiveJob>> activeJobs = Rxn<List<ActiveJob>>();
  Rxn<List<ActiveJob>> suggestionJobs = Rxn<List<ActiveJob>>();

  // NEW: search
  final TextEditingController searchController = TextEditingController();
  RxString searchQuery = "".obs;

  callMethods() async {
    await authContollers.technicianDashboardController();

    isOnline.value = authContollers.technicianDashboardData.value?.data.technician.isOnline == 0 ? false : true;
    technicianData.value = authContollers.technicianDashboardData.value?.data.technician;
    activeJobs.value = authContollers.technicianDashboardData.value?.data.activeJobs;
    suggestionJobs.value = authContollers.technicianDashboardData.value?.data.suggestions;
    await authContollers.getTechnicianProfileController(id: authContollers.userProfileData.value?.data?.technicianId);
    await authContollers.setUserOnlineStatus(true);
  }

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  RxBool isOnline = false.obs;

  // filter function
  List<ActiveJob> _filterJobs(List<ActiveJob>? jobs) {
    if (jobs == null) return [];
    if (searchQuery.value.isEmpty) return jobs;
    final q = searchQuery.value.toLowerCase();
    return jobs.where((job) => (job.categoryName?.toLowerCase().contains(q) ?? false) || (job.city?.toLowerCase().contains(q) ?? false) || (job.status?.toLowerCase().contains(q) ?? false)).toList();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          return Container(
            color: AppColors.blueColor,
            height: size.height,
            width: size.width,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Welcome + Avatar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("welcome".tr, style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 13)),
                              SizedBox(height: 4.h),
                              SizedBox(
                                width: size.width * 0.65,
                                child: Obx(() {
                                  return Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    technicianData.value?.name ?? "loading".tr,
                                    style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 20.sp),
                                  );
                                }),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Obx(() {
                                return Container(
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white),
                                  ),
                                  child: Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,

                                      border: Border.all(color: Colors.white),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        imageUrl: (technicianData.value?.profileMedia ?? "https://media.istockphoto.com/id/2212478721/vector/minimalistic-grey-silhouette-of-unidentified-man.jpg?s=612x612&w=0&k=20&c=Dw0xLhcc8a2opQYXMjqyTnNjRMmqMc860KUSvE5oAec="),
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                        errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                              SizedBox(width: size.width * 0.02),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => AllNotificationsScreen());
                                },
                                child: SvgPicture.asset("assets/svgs/notification.svg"),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      // Search
                      CustomField(
                        controller: searchController,
                        textColor: const Color(0xffA0A0A0),
                        color: Colors.white,
                        text: "search_placeholder".tr,
                        isPrefixIcon: true,
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        onChange: (val) {
                          searchQuery.value = val;
                        },
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    child: authContollers.technicianDashboardLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : SingleChildScrollView(
                            padding: EdgeInsets.all(16.w),
                            child: Obx(() {
                              final filteredActive = _filterJobs(activeJobs.value);
                              final filteredSuggestions = _filterJobs(suggestionJobs.value);

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("availability_status".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                      Switch(
                                        value: isOnline.value,
                                        onChanged: (_) async {
                                          await authContollers.changeTechnicianStatusController().then((value) {
                                            isOnline.value = !isOnline.value;
                                          });
                                        },
                                        activeColor: Colors.green,
                                        overlayColor: const WidgetStatePropertyAll(Colors.green),
                                      ),
                                    ],
                                  ),
                                  Text("available_for_jobs".tr),

                                  const SizedBox(height: 16),

                                  // Stats Row
                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_statCard("rating".tr, "${technicianData.value?.rating ?? 0}"), _statCard("jobs_done".tr, "${technicianData.value?.totalJobs ?? 0}"), _statCard("wallet".tr, "Rs.${technicianData.value?.id ?? 0}")]),

                                  const SizedBox(height: 20),

                                  // Active Jobs
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => NewJobsTechnicianScreen(isNewJobs: false, activeJobs: activeJobs.value!, newJobs: suggestionJobs.value!));
                                    },
                                    child: _sectionHeader("active_jobs".tr),
                                  ),
                                  const SizedBox(height: 8),

                                  Column(
                                    children: (filteredActive.isEmpty)
                                        ? [Center(child: Text("no_active_jobs".tr))]
                                        : List.generate(
                                            filteredActive.length,
                                            (index) => _jobCard(
                                              category: filteredActive[index].categoryName ?? "",
                                              title: filteredActive[index].name ?? "",
                                              location: filteredActive[index].city ?? "",
                                              time: DateFormat("MMM d, yy • hh:mm a").format(filteredActive[index].time ?? DateTime.now()),
                                              price: "Rs.${filteredActive[index].budget}",
                                              status: filteredActive[index].status ?? "",
                                              statusColor: Colors.orange,
                                              actions: [
                                                CustomButton(
                                                  onTap: () {
                                                    Get.to(() => UpdateTechnicianJobStatusScreen(id: (filteredActive[index].id ?? 0).toString()));
                                                  },
                                                  name: "update_status".tr,
                                                  textColor: Colors.white,
                                                ),
                                                CustomButton(
                                                  onTap: () {
                                                    Get.to(() => JobDetailsScreen(isWorking: true, isTechnician: true, jobId: (filteredActive[index].id ?? 0).toString()));
                                                  },
                                                  name: "view_details".tr,
                                                  textColor: AppColors.primaryColor,
                                                  color: Colors.white,
                                                  borderColor: AppColors.primaryColor,
                                                ),
                                              ],
                                            ),
                                          ),
                                  ),

                                  const SizedBox(height: 20),

                                  // New Jobs
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => NewJobsTechnicianScreen(isNewJobs: true, activeJobs: activeJobs.value!, newJobs: suggestionJobs.value!));
                                    },
                                    child: _sectionHeader("new_jobs".tr),
                                  ),
                                  const SizedBox(height: 8),
                                  Column(
                                    children: (filteredSuggestions.isEmpty)
                                        ? [Center(child: Text("no_new_jobs".tr))]
                                        : List.generate(
                                            filteredSuggestions.length,
                                            (index) => Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                                              child: _jobCard(
                                                category: filteredSuggestions[index].categoryName ?? "",

                                                title: filteredSuggestions[index].name ?? "",
                                                location: filteredSuggestions[index].city ?? "",
                                                time: DateFormat("MMM d, yy • hh:mm a").format(filteredSuggestions[index].time ?? DateTime.now()),
                                                price: "Rs.${filteredSuggestions[index].budget}",
                                                status: filteredSuggestions[index].isbidding ? "applied" : filteredSuggestions[index].status ?? "",
                                                statusColor: filteredSuggestions[index].isbidding ? Colors.green : Colors.orange,
                                                actions: [
                                                  CustomButton(
                                                    onTap: () {
                                                      filteredSuggestions[index].isbidding ? null : Get.to(() => ApplyForJobScreen(id: (filteredSuggestions[index].id ?? 0).toString()));
                                                    },

                                                    name: filteredSuggestions[index].isbidding ? "already_applied".tr : "apply".tr,
                                                    textColor: Colors.white,
                                                    color: filteredSuggestions[index].isbidding ? Colors.green.withOpacity(0.55) : AppColors.primaryColor,
                                                  ),
                                                  CustomButton(
                                                    onTap: () {
                                                      Get.to(() => JobDetailsScreen(isAlreadyApplied: filteredSuggestions[index].isbidding, isTechnician: true, jobId: (filteredSuggestions[index].id ?? 0).toString()));
                                                    },
                                                    name: "view_details".tr,
                                                    textColor: AppColors.primaryColor,
                                                    color: Colors.white,
                                                    borderColor: AppColors.primaryColor,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                  ),
                                ],
                              );
                            }),
                          ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _statCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        Text("view_all".tr),
      ],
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
