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
import 'package:intl/intl.dart';
import 'package:video_player/video_player.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  String? selectedCity;
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();
  String? dbTime;

  MediaController controller = Get.put(MediaController());
  // Add-ons
  final RxList<String> selectedAddOns = <String>[].obs;

  final List<Map<String, dynamic>> addOns = [
    {"name": "Deep Clean", "price": 500},
    {"name": "Sofa Shampoo", "price": 700},
    {"name": "Full House Clean", "price": 1500},
  ];

  var selectedCategory = RxnString();

  AuthContollers authContollers = Get.find();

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
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "Post a Job",
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 25),
                        const Text("What type of service do you need?", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Obx(() {
                          final items = authContollers.categoriesData.value?.data?.map((e) => e.name.toString()).toSet().toList() ?? [];

                          return CustomDropdown<String>(
                            items: items,
                            value: items.contains(selectedCategory.value) ? selectedCategory.value : null,
                            hint: "service_categories".tr,
                            label: "Categories",
                            onChanged: (val) {
                              if (val != null) {
                                selectedCategory.value = val;
                                print(selectedCategory.value);
                              }
                            },
                            labelBuilder: (item) => item,
                          );
                        }),
                        SizedBox(height: 12),
                        // Text Field
                        Text("Describe the job", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 8),
                        TextField(
                          maxLength: 200,
                          maxLines: 4,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.textFieldColor,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                          ),
                        ),

                        const SizedBox(height: 20),
                        Text("Preferred Date/Time", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 12),

                        CustomField(validator: (value) => value!.isEmpty ? "Please enter address" : null, color: AppColors.greyColor.withOpacity(0.15), controller: addressCtrl, text: "Address"),
                        const SizedBox(height: 12),

                        /// Date
                        CustomField(
                          validator: (value) => value!.isEmpty ? "Please choose date" : null,
                          color: AppColors.greyColor.withOpacity(0.15),
                          controller: dateCtrl,
                          isSuffixIcon: true,
                          text: "Date",
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime(2100));
                              if (picked != null) {
                                dateCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
                              }
                            },
                            child: const Icon(Icons.calendar_today, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 12),

                        /// Time
                        CustomField(
                          validator: (value) => value!.isEmpty ? "Please choose time" : null,
                          color: AppColors.greyColor.withOpacity(0.15),
                          controller: timeCtrl,
                          text: "Time",
                          isSuffixIcon: true,
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              if (dateCtrl.text.isEmpty) {
                                showErrorSnackbar("Please select a date first");
                                return;
                              }
                              TimeOfDay? picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                              if (picked != null) {
                                DateTime date = DateTime.parse(dateCtrl.text);
                                final selectedTime = DateTime(date.year, date.month, date.day, picked.hour, picked.minute);

                                dbTime = "${DateFormat('yyyy-MM-dd').format(date)} ${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00";
                                timeCtrl.text = picked.format(context);
                              }
                            },
                            child: const Icon(Icons.access_time, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 12),

                        const Text("Add photo or video", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 20),

                        Obx(() {
                          return SizedBox(
                            child: controller.file.value != null
                                ? controller.isVideo.value
                                      ? Center(
                                          child: Container(
                                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                                            height: size.height * 0.4,

                                            child: controller.isVideoInitialized.value
                                                ? Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      AspectRatio(aspectRatio: controller.videoController!.value.aspectRatio, child: VideoPlayer(controller.videoController!)),
                                                      IconButton(
                                                        icon: Icon(controller.isPlaying.value ? Icons.pause_circle : Icons.play_circle, size: 50, color: Colors.white),
                                                        onPressed: controller.togglePlayPause,
                                                      ),
                                                    ],
                                                  )
                                                : const Center(child: CircularProgressIndicator()),
                                          ),
                                        )
                                      : ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Image.file(controller.file.value!, fit: BoxFit.cover, width: double.infinity, height: 250),
                                        )
                                : GestureDetector(
                                    onTap: controller.pickMedia,
                                    child: DottedBorder(
                                      options: RoundedRectDottedBorderOptions(
                                        radius: Radius.circular(12),
                                        dashPattern: [6, 3],
                                        strokeWidth: 1, // border thickness
                                        color: AppColors.blackColor.withOpacity(0.4),
                                      ),
                                      child: Container(
                                        width: 350,
                                        height: 250,
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Text("upload photo or video", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                            const SizedBox(height: 5),
                                            const Text("upload photo or video for your service"),
                                            const SizedBox(height: 15),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                              decoration: BoxDecoration(color: AppColors.textFieldColor, borderRadius: BorderRadius.circular(8)),
                                              child: const Text("Upload", style: TextStyle(fontWeight: FontWeight.bold)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                          );
                        }),
                        SizedBox(height: size.height * 0.01),
                        CustomButton(name: "Next", textColor: Colors.white),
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
