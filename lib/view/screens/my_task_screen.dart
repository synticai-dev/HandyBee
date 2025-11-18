import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/client_jobs_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:handy_bee_app/view/commonWidgets/common_widgets.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';
import 'package:handy_bee_app/view/screens/broadcast_screen.dart';
import 'package:handy_bee_app/view/screens/job_details.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:handy_bee_app/view/screens/view_status_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class MyTaskScreen extends StatefulWidget {
  final VoidCallback? onVisible;

  const MyTaskScreen({super.key, this.onVisible});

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

  double _offset = 0; // for slide animation

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (details.primaryVelocity! < 0) {
      // Swipe right → left
      if (selectedIndex < 2) {
        setState(() {
          _offset = -100; // slide left
        });
        Future.delayed(const Duration(milliseconds: 100), () {
          setState(() {
            selectedIndex++;
            _offset = 0;
          });
        });
      }
    } else if (details.primaryVelocity! > 0) {
      // Swipe left → right
      if (selectedIndex > 0) {
        setState(() {
          _offset = 100; // slide right
        });
        Future.delayed(const Duration(milliseconds: 100), () {
          setState(() {
            selectedIndex--;
            _offset = 0;
          });
        });
      }
    }
  }

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authContollers.getClientJobsController();
    await authContollers.setUserOnlineStatus(true);
  }

  @override
  Widget build(BuildContext context) {
    widget.onVisible?.call();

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
              Row(
                children: [
                  Expanded(child: SizedBox()),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                      child: Text(
                        "my_task".tr,
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.to(() => BroadCastScreen());
                      },
                      child: Icon(Icons.wifi_tethering, color: Colors.white),
                    ),
                  ),
                ],
              ),

              /// Body with Tabs
              Expanded(
                child: GestureDetector(
                  onHorizontalDragEnd: _onHorizontalDragEnd,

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
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                    height: 43,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(index == 0 ? 10 : 0), topLeft: Radius.circular(index == 0 ? 10 : 0), bottomRight: Radius.circular(index == 2 ? 10 : 0), topRight: Radius.circular(index == 2 ? 10 : 0)),
                                      color: isSelected ? const Color(0xFF1E4B7A) : Colors.white,
                                      border: Border.all(color: Colors.grey.shade300),
                                      boxShadow: isSelected ? [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))] : [],
                                    ),
                                    child: AnimatedScale(
                                      duration: const Duration(milliseconds: 200),
                                      scale: isSelected ? 1.1 : 1.0,
                                      curve: Curves.easeInOut,
                                      child: AnimatedDefaultTextStyle(
                                        duration: const Duration(milliseconds: 300),
                                        style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.w600, fontSize: isSelected ? 13 : 12),
                                        child: Text(tabs[index]),
                                      ),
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
                                                  category: data?[index].categoryName ?? "",
                                                  secondButtonText: "view_details".tr,

                                                  onTapUpdateStatus: () {
                                                    Get.to(() => JobDetailsScreen(isWorking: isWorkingJob, isCustomer: true, jobId: (data?[index].id).toString()));
                                                  },

                                                  firstButtonText: isWorkingJob ? "view_status".tr : "view_bids".tr,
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
                                                List<Job>? data = authContollers.clientJobsData.value?.completedJobs;
                                                return CommonWidgets.CommonJobTemplete(
                                                  category: data?[index].categoryName ?? "",
                                                  onTapUpdateStatus: () {
                                                    showRatingDialog(context: context, taskId: (data?[index].id ?? 0).toString());

                                                    // Get.to(() => JobDetailsScreen(isCustomer: true, jobId: (data?[index].id).toString()));
                                                  },
                                                  title: data?[index].name ?? "",
                                                  mediaQuerySize: size,
                                                  secondButtonText: "Rate Technician",

                                                  onTapViewDetails: () {
                                                    Get.to(() => JobDetailsScreen(isCustomer: true, isCompletedJob: true, jobId: (data?[index].id).toString()));
                                                  },
                                                  firstButtonText: "view_details".tr,
                                                  isSecondIcon: data?[index].rating == 0 ? true : false,

                                                  image: data?[index].media ?? "",
                                                  status: data?[index].status ?? "",
                                                  cash: DateFormat("MMM d, yy • hh:mm a").format(data?[index].time ?? DateTime.now()).toString(),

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

                                              return Container(
                                                margin: const EdgeInsets.all(12),
                                                padding: const EdgeInsets.all(14),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(16),
                                                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 3))],
                                                ),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                          height: 50,
                                                          width: 50,
                                                          decoration: BoxDecoration(
                                                            shape: BoxShape.circle,

                                                            border: Border.all(color: Colors.black12),
                                                          ),
                                                          child: ClipRRect(
                                                            borderRadius: BorderRadius.circular(12),
                                                            child: CachedNetworkImage(
                                                              imageUrl: tech?.profileMedia ?? "",
                                                              fit: BoxFit.cover,
                                                              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                                              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                            ),
                                                          ),
                                                        ),

                                                        // CircleAvatar(radius: 28, backgroundImage: NetworkImage(tech?.profileMedia ?? "")),
                                                        const SizedBox(width: 12),
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(tech?.categoryName ?? "", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                                              Text(tech?.name ?? "", style: const TextStyle(fontSize: 13, color: Colors.black54)),
                                                              Text("Last Hired Date: ${tech?.updatedAt}", style: const TextStyle(fontSize: 12, color: Colors.black54)),
                                                              Text("Total Jobs With Me: ${tech?.totalJobs} Jobs", style: const TextStyle(fontSize: 12, color: Colors.black54)),
                                                              const SizedBox(height: 4),
                                                              Row(
                                                                children: [
                                                                  const Icon(Icons.star, color: Colors.amber, size: 16),
                                                                  Text(" ${tech?.rating ?? ""}  ·  ${tech?.totalJobs} Jobs", style: const TextStyle(fontSize: 12, color: Colors.black54)),
                                                                ],
                                                              ),
                                                              const SizedBox(height: 10),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: CustomButton(
                                                            onTap: () {
                                                              Get.to(() => TechnicianProfileScreen(isRehire: true, id: (tech?.id ?? "").toString()));
                                                            },
                                                            name: "view_profile".tr,
                                                            textColor: Colors.white,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 10),
                                                        Expanded(
                                                          child: CustomButton(
                                                            onTap: () {
                                                              Get.to(() => BookCleaningScreen(technicianId: (tech?.id ?? "").toString(), index: 0, categoryId: (tech?.categoryId ?? "").toString()));
                                                            },

                                                            name: "rehire".tr,
                                                            textColor: AppColors.primaryColor,
                                                            color: Colors.white,
                                                            borderColor: AppColors.primaryColor,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );

                                              //  Card(
                                              //   color: Colors.white,
                                              //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                              //   margin: const EdgeInsets.only(bottom: 12),
                                              //   child: ListTile(
                                              //     contentPadding: const EdgeInsets.all(12),
                                              //     leading: ClipRRect(
                                              //       borderRadius: BorderRadius.circular(24),
                                              //       child: CachedNetworkImage(
                                              //         imageUrl: tech?.profileMedia ?? "",
                                              //         fit: BoxFit.cover,
                                              //         placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                              //         errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                              //       ),
                                              //     ),
                                              //     title: Text(
                                              //       tech?.categoryName ?? "",
                                              //       style: const TextStyle(fontWeight: FontWeight.bold),
                                              //       maxLines: 1,
                                              //       overflow: TextOverflow.ellipsis,
                                              //     ),
                                              //     subtitle: Column(
                                              //       crossAxisAlignment: CrossAxisAlignment.start,
                                              //       children: [
                                              //         Text(tech?.name ?? "", maxLines: 1, overflow: TextOverflow.ellipsis),
                                              //         const SizedBox(height: 4),
                                              //         Row(
                                              //           children: [
                                              //             const Icon(Icons.star, size: 16, color: Colors.amber),
                                              //             const SizedBox(width: 4),
                                              //             Flexible(
                                              //               child: Text("${tech?.rating ?? 0}  •  ${tech?.totalJobs ?? 0} ${"jobs".tr}", style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
                                              //             ),
                                              //           ],
                                              //         ),
                                              //       ],
                                              //     ),
                                              //     trailing: OutlinedButton(
                                              //       onPressed: () {},
                                              //       style: OutlinedButton.styleFrom(
                                              //         foregroundColor: Colors.orange,
                                              //         side: const BorderSide(color: Colors.orange),
                                              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                              //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                              //       ),
                                              //       child: Text("rehire".tr, maxLines: 1, overflow: TextOverflow.ellipsis),
                                              //     ),
                                              //   ),
                                              // );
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

  void showRatingDialog({required BuildContext context, required String taskId}) {
    final TextEditingController commentController = TextEditingController();
    final ImagePicker picker = ImagePicker();
    List<XFile> selectedImages = [];
    double rating = 0.0;

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Rating bar
                      RatingBar.builder(
                        initialRating: rating,
                        minRating: 1,
                        direction: Axis.horizontal,
                        allowHalfRating: false,
                        itemCount: 5,
                        itemSize: 36,
                        unratedColor: Colors.amber.withOpacity(0.3),
                        itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
                        onRatingUpdate: (r) => setState(() => rating = r),
                      ),
                      const SizedBox(height: 14),

                      // Image upload area
                      GestureDetector(
                        onTap: () async {
                          final images = await picker.pickMultiImage();
                          if (images.isNotEmpty) {
                            setState(() => selectedImages = images);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Column(
                            children: [
                              const Icon(Icons.camera_alt_outlined, color: Colors.grey, size: 28),
                              const SizedBox(height: 6),
                              const Text("Attach proof of work", style: TextStyle(fontSize: 14, color: Colors.grey)),
                              if (selectedImages.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                SizedBox(
                                  height: 70,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: selectedImages.length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4),
                                        child: Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(8),
                                              child: Image.file(File(selectedImages[index].path), width: 70, height: 70, fit: BoxFit.cover),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
                                              child: GestureDetector(
                                                onTap: () {
                                                  setState(() => selectedImages.removeAt(index));
                                                },
                                                child: Container(
                                                  decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                                  child: const Icon(Icons.close, size: 16, color: Colors.white),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Comment box
                      TextField(
                        controller: commentController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: "Add a comment",
                          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Submit button
                      Obx(() {
                        return CustomButton(
                          textColor: Colors.white,
                          isLoading: authContollers.addRatingIsLoading.value,

                          name: "Submit Feedback",
                          onTap: () async {
                            authContollers.addRatingController(taskId: taskId, rating: rating.toInt().toString(), review: commentController.text, media: selectedImages).then((value) async {
                              if (value == true) {
                                await authContollers.getClientJobsController();
                              }
                            });
                          },
                        );
                      }),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
