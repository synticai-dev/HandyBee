import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/models/categories_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:intl/intl.dart';
import 'package:video_player/video_player.dart';

class PostJobScreen extends StatefulWidget {
  String categoryId;
  PostJobScreen({super.key, required this.categoryId});
  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  Datum? selectedPacakge;

  String? selectedCity;
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();
  String? dbTime;

  MediaController controller = Get.put(MediaController());
  final RxList<String> selectedAddOns = <String>[].obs;

  final List<Map<String, dynamic>> addOns = [
    {"name": "deep_clean".tr, "price": 500},
    {"name": "sofa_shampoo".tr, "price": 700},
    {"name": "full_house_clean".tr, "price": 1500},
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
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "post_a_job".tr,
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),

              // Body
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomDropdown<Datum>(
                          label: "",
                          hint: "select_category".tr,
                          items: authContollers.categoriesData.value?.data ?? [],
                          value: selectedPacakge,
                          onChanged: (val) {
                            setState(() => selectedPacakge = val);
                            print(selectedPacakge?.id);
                          },
                          labelBuilder: (item) => "${item.name}",
                        ),
                        CustomDropdown<String>(label: "", hint: "select_city".tr, items: ["Karachi", "Lahore", "Islamabad"], value: selectedCity, onChanged: (val) => setState(() => selectedCity = val), labelBuilder: (item) => item),
                        const SizedBox(height: 12),

                        Text("describe_job".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 8),
                        TextField(
                          maxLength: 200,
                          maxLines: 4,
                          controller: descriptionController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.textFieldColor,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                          ),
                        ),
                        const SizedBox(height: 20),

                        Text("preferred_date_time".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),

                        CustomField(validator: (value) => value!.isEmpty ? "please_enter_address".tr : null, color: AppColors.greyColor.withOpacity(0.15), controller: addressCtrl, text: "address".tr),
                        const SizedBox(height: 12),

                        /// Date
                        CustomField(
                          validator: (value) => value!.isEmpty ? "please_choose_date".tr : null,
                          color: AppColors.greyColor.withOpacity(0.15),
                          controller: dateCtrl,
                          isSuffixIcon: true,
                          text: "date".tr,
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
                          validator: (value) => value!.isEmpty ? "please_choose_time".tr : null,
                          color: AppColors.greyColor.withOpacity(0.15),
                          controller: timeCtrl,
                          text: "time".tr,
                          isSuffixIcon: true,
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              if (dateCtrl.text.isEmpty) {
                                showErrorSnackbar("please_select_date_first".tr);
                                return;
                              }
                              TimeOfDay? picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                              if (picked != null) {
                                DateTime date = DateTime.parse(dateCtrl.text);
                                dbTime = "${DateFormat('yyyy-MM-dd').format(date)} ${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00";
                                timeCtrl.text = picked.format(context);
                              }
                            },
                            child: const Icon(Icons.access_time, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 12),

                        Text("optional_budget".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 12),

                        CustomField(controller: amountController, text: "enter_amount".tr, keyboardType: TextInputType.number),
                        const SizedBox(height: 20),

                        Text("add_photo_video".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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

                        SizedBox(height: size.height * 0.01),
                        Obx(() {
                          return CustomButton(
                            isLoading: authContollers.bookJobIsLoading.value,
                            onTap: () async {
                              print((selectedPacakge?.id == 0 ? null : selectedPacakge?.id).toString());
                              await authContollers
                                  .bookJobController(
                                    categoryId: (selectedPacakge?.id == null ? "" : selectedPacakge?.id).toString(),
                                    address: addressCtrl.text,
                                    city: selectedCity ?? "",
                                    date: dateCtrl.text,
                                    startTime: dbTime ?? "",
                                    addOns: [],
                                    vourcherCode: "",

                                    budget: amountController.text,
                                    description: descriptionController.text,
                                    media: controller.file.value?.path ?? "",
                                    packageId: "",
                                  )
                                  .then((value) {
                                    if (value == true) {
                                      Get.off(() => BottomNavScreen());
                                    }
                                  });
                            },
                            name: "next".tr,
                            textColor: Colors.white,
                          );
                        }),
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
