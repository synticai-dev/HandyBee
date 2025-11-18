import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:video_player/video_player.dart';

class UpdateTechnicianJobStatusScreen extends StatefulWidget {
  String id;
  UpdateTechnicianJobStatusScreen({super.key, required this.id});

  @override
  State<UpdateTechnicianJobStatusScreen> createState() => _UpdateTechnicianJobStatusScreenState();
}

class _UpdateTechnicianJobStatusScreenState extends State<UpdateTechnicianJobStatusScreen> {
  String? selectedStatus;
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  final TextEditingController amountController = TextEditingController();

  final TextEditingController timeCtrl = TextEditingController();
  String? dbTime;

  MediaController controller = Get.put(MediaController());
  // Add-ons
  final RxList<String> selectedAddOns = <String>[].obs;

  var selectedCategory = RxnString();

  AuthContollers authContollers = Get.find();

  @override
  void initState() {
    selectedStatus = "On the way";
    super.initState();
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: FittedBox(
                        child: Center(
                          child: Text(
                            "update_job_status".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                          ),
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
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("update_job_status".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16)),
                        CustomDropdown<String>(label: "", hint: "Select Status", items: ["On the way", "Work started", "Work paused", "Work completed"], value: selectedStatus, onChanged: (val) => setState(() => selectedStatus = val), labelBuilder: (item) => item),
                        SizedBox(height: 10),

                        CustomField(maxLine: 4, text: "note".tr, controller: descriptionController),
                        SizedBox(height: 10),
                        Text("add_photo_or_video".tr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),

                        const SizedBox(height: 20),

                        Obx(() {
                          return SizedBox(
                            child: controller.files.isNotEmpty
                                ? Obx(() {
                                    return SizedBox(
                                      height: size.height * 0.4,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: controller.files.length,
                                        itemBuilder: (context, index) {
                                          final file = controller.files[index];
                                          final isVideo = controller.isVideoList[index];
                                          final videoController = controller.videoControllers[index];

                                          return Padding(
                                            padding: const EdgeInsets.only(right: 10),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(12),
                                              child: isVideo
                                                  ? SizedBox(
                                                      width: 300,
                                                      child: videoController.value.isInitialized
                                                          ? Stack(
                                                              alignment: Alignment.center,
                                                              children: [
                                                                AspectRatio(aspectRatio: videoController.value.aspectRatio, child: VideoPlayer(videoController)),

                                                                GestureDetector(
                                                                  onTap: () {
                                                                    controller.togglePlayPauseButton(index);
                                                                  },
                                                                ),
                                                              ],
                                                            )
                                                          : const Center(child: CircularProgressIndicator()),
                                                    )
                                                  : Image.file(file, fit: BoxFit.cover, width: 300, height: double.infinity),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  })
                                : GestureDetector(
                                    onTap: controller.pickMultipleMedia,
                                    child: DottedBorder(
                                      options: RoundedRectDottedBorderOptions(radius: const Radius.circular(12), dashPattern: [6, 3], strokeWidth: 1, color: AppColors.blackColor.withOpacity(0.4)),
                                      child: Container(
                                        width: 350,
                                        height: 250,
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text("upload_photo_video".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                            const SizedBox(height: 5),
                                            Text("upload_service_media".tr),
                                            const SizedBox(height: 15),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                              decoration: BoxDecoration(color: AppColors.textFieldColor, borderRadius: BorderRadius.circular(8)),
                                              child: Text("upload".tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                          );
                        }),

                        SizedBox(height: size.height * 0.02),
                        Obx(() {
                          return CustomButton(
                            isLoading: authContollers.updateJobStatusLoading.value,
                            onTap: () async {
                              authContollers.updateJobStatusController(id: widget.id, media: controller.files.map((file) => XFile(file.path)).toList(), description: descriptionController.text, status: selectedStatus ?? "").then((value) {
                                if (value == true) {
                                  Navigator.pop(context);
                                }
                              });
                            },
                            name: "submit_update".tr,
                            textColor: Colors.white,
                          );
                        }),
                        // Upload Box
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
}
