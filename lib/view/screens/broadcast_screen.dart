import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class BroadCastScreen extends StatefulWidget {
  const BroadCastScreen({super.key});

  @override
  State<BroadCastScreen> createState() => _BroadCastScreenState();
}

class _BroadCastScreenState extends State<BroadCastScreen> {
  final authController = Get.find<AuthContollers>();
  Rx<bool> isExpanded = false.obs;

  @override
  void initState() {
    callMethod();
    super.initState();
  }

  callMethod() async {
    await authController.myBroadcastController().then((value) async {
      if (value == true) {
        await authController.watchTaskExistence(categoryId: (authController.myBroadcastJob.value?.data?.categoryId ?? 0).toString(), taskId: (authController.myBroadcastJob.value?.data?.id ?? 0).toString());
      }
    });
    authController.taskExists.value ? null : await authController.viewBroadcastBidController(id: (authController.myBroadcastJob.value?.data?.id ?? 0).toString());
  }

  @override
  void dispose() {
    authController.listener?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: mediaQuerySize.height.h,
          width: mediaQuerySize.width.w,
          color: AppColors.blueColor,

          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.03.w, vertical: mediaQuerySize.height * 0.03.h),
                child: Row(
                  children: [
                    Expanded(child: SizedBox()),
                    Center(
                      child: Text(
                        "broadcast_jobs".tr,
                        style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.whiteColor),
                      ),
                    ),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),

              SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: mediaQuerySize.width.w,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: Obx(() {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02.w),
                      child: authController.loadingMyBroadcast.value || authController.jobCheckLoading.value || authController.viewBroadcastbidLoading.value
                          ? Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: Center(child: CircularProgressIndicator(color: AppColors.primaryColor)),
                            )
                          : authController.taskExists.value
                          ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(textAlign: TextAlign.center, "job_live_message".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14)),
                                  SizedBox(height: 30),

                                  Center(
                                    child: Padding(padding: const EdgeInsets.only(left: 55, right: 55), child: Lottie.asset('assets/animations/Find people.json')),
                                  ),
                                  SizedBox(height: 20),
                                ],
                              ),
                            )
                          : authController.viewBroadcastBidData.value?.success == true
                          ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 20),

                                  Text("job_information".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14)),
                                  SizedBox(height: 7),
                                  _jobCard(
                                    title: authController.viewBroadcastBidData.value?.task?.name ?? "",
                                    category: authController.viewBroadcastBidData.value?.data?.categoryName ?? "",
                                    location: authController.viewBroadcastBidData.value?.task?.city ?? "",
                                    time: DateFormat("MMM d, yy • hh:mm a").format(authController.viewBroadcastBidData.value?.data?.createdAt ?? DateTime.now()),

                                    price: (authController.viewBroadcastBidData.value?.task?.budget ?? 0).toString(),
                                    status: "",
                                    statusColor: Colors.white,
                                    actions: [],
                                  ),
                                  SizedBox(height: 20),
                                  Text("applicant".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14)),
                                  SizedBox(height: 7),
                                  SizedBox(
                                    width: mediaQuerySize.width,
                                    child: Card(
                                      color: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      elevation: 3,
                                      // margin: const EdgeInsets.all(12),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // Top Row (Profile info)
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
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
                                                      imageUrl: (authController.viewBroadcastBidData.value?.data?.profileMedia ?? ""),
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
                                                          Icon(Icons.star, size: 17, color: AppColors.amberColor),

                                                          Expanded(
                                                            child: Text(" ${authController.viewBroadcastBidData.value?.data?.categoryName ?? ""}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 4),

                                                      // Text(data?.technicians?.categoryName ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                                      Row(
                                                        children: [
                                                          Icon(Icons.person, size: 17, color: AppColors.amberColor),

                                                          Expanded(
                                                            child: Text(" ${authController.viewBroadcastBidData.value?.data?.name ?? ""}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
                                                          ),
                                                        ],
                                                      ),
                                                      // Text(data?.technicians?.name ?? "", style: TextStyle(color: Colors.grey.shade700)),
                                                      const SizedBox(height: 4),
                                                      Row(
                                                        children: [
                                                          const Icon(Icons.star_border_purple500, color: Colors.amber, size: 16),
                                                          const SizedBox(width: 4),
                                                          Text('${authController.viewBroadcastBidData.value?.data?.rating ?? ""}', style: const TextStyle(fontWeight: FontWeight.w500)),
                                                          const SizedBox(width: 6),
                                                          Text('•  ${authController.viewBroadcastBidData.value?.data?.totalJobs ?? ""} Jobs', style: TextStyle(color: Colors.grey.shade600)),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 4),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      'Rs. ${authController.viewBroadcastBidData.value?.task?.budget ?? ""}',
                                                      style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 14),
                                                    ),
                                                    // Text("${authController.viewBroadcastBidData.value?.task?.estimatedTime ?? ""} hours", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                                    // const SizedBox(height: 6),
                                                    // const Icon(Icons.chat_bubble_outline, color: Colors.orange, size: 18),
                                                  ],
                                                ),
                                              ],
                                            ),

                                            const SizedBox(height: 10),

                                            // Media thumbnails
                                            const SizedBox(height: 12),

                                            // Buttons
                                            SizedBox(
                                              width: mediaQuerySize.width,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Obx(() {
                                                      return CustomButton(
                                                        // isLoading: isLoading,
                                                        name: "hire".tr,
                                                        isLoading: authController.acceptRejectBroadcastJobLoading.value,
                                                        onTap: () async {
                                                          authController.acceptRejectBroadcastBidController(id: (authController.viewBroadcastBidData.value?.bidId ?? 0).toString(), status: "accepted").then((value) {
                                                            Get.off(() => BottomNavScreen());
                                                          });
                                                        },
                                                        color: AppColors.primaryColor,
                                                        textColor: Colors.white,
                                                        borderRadius: 12,
                                                        isTitleCenter: true,
                                                        width: double.infinity,
                                                      );
                                                    }),
                                                  ),
                                                  SizedBox(width: 10),
                                                  Expanded(
                                                    child: CustomButton(
                                                      name: "view_profile".tr,
                                                      onTap: () {
                                                        Get.to(() => TechnicianProfileScreen(bidId: (authController.viewBroadcastBidData.value?.bidId ?? 0).toString(), id: (authController.viewBroadcastBidData.value?.data?.id ?? 0).toString(), isBroadcastBid: true));
                                                      },
                                                      color: Colors.white,
                                                      textColor: AppColors.primaryColor,
                                                      borderColor: AppColors.primaryColor,
                                                      borderRadius: 12,
                                                      isTitleCenter: true,
                                                      width: double.infinity,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Center(child: Text("no_broadcast_jobs".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14))),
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
