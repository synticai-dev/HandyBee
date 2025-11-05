import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/image_picker_widget.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/technician_bottom_nav_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class ApplyForJobScreen extends StatefulWidget {
  String id;
  ApplyForJobScreen({super.key, required this.id});

  @override
  State<ApplyForJobScreen> createState() => _ApplyForJobScreenState();
}

class _ApplyForJobScreenState extends State<ApplyForJobScreen> {
  final AuthContollers authContollers = Get.find();

  TextEditingController messageController = TextEditingController();

  TextEditingController timeController = TextEditingController();
  TextEditingController budgetController = TextEditingController();

  MediaController controller = Get.put(MediaController());

  GlobalKey<FormState> _globalKey = GlobalKey();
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
          child: Form(
            key: _globalKey,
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
                          "apply_for_job".tr,
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),

                /// Body
                Expanded(
                  child: Container(
                    width: size.width,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("submit_your_quote".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 17, color: AppColors.lightBlackColor)),
                          const SizedBox(height: 8),
                          CustomField(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please fill this field";
                              }
                              return null;
                            },
                            keyboardType: TextInputType.number,
                            controller: budgetController,
                            text: "your_price_offer_npr".tr,
                            textColor: AppColors.lightBlackColor,
                          ),

                          const SizedBox(height: 8),
                          CustomField(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please fill this field";
                              }
                              return null;
                            },
                            keyboardType: TextInputType.number,
                            controller: timeController,
                            text: "Expected completion time (hrs)",
                            textColor: AppColors.lightBlackColor,
                          ),
                          const SizedBox(height: 10),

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
                          const SizedBox(height: 10),

                          CustomField(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please fill this field";
                              }
                              return null;
                            },
                            controller: messageController,
                            text: "message_to_customer".tr,
                            maxLine: 4,
                            textColor: AppColors.lightBlackColor,
                          ),

                          SizedBox(height: 20),

                          Obx(() {
                            return CustomButton(
                              isLoading: authContollers.applyForJobLoading.value,
                              name: "apply".tr,
                              onTap: () async {
                                if (_globalKey.currentState!.validate()) {
                                  await authContollers.applyForJobController(media: controller.files.map((file) => XFile(file.path)).toList(), time: timeController.text, id: widget.id, amount: budgetController.text, message: messageController.text).then((value) {
                                    if (value == true) {
                                      Get.offAll(() => TechnicianBottomNavScreen());
                                    }
                                  });
                                }
                              },
                              color: AppColors.primaryColor,
                              textColor: Colors.white,
                              borderRadius: 12,
                            );
                          }),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
