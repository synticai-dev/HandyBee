import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';

class TechnicianProfileScreen extends StatefulWidget {
  bool isTechnician;
  final String id;
  TechnicianProfileScreen({super.key, required this.id, this.isTechnician = false});

  @override
  State<TechnicianProfileScreen> createState() => _TechnicianProfileScreenState();
}

class _TechnicianProfileScreenState extends State<TechnicianProfileScreen> {
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();

  MediaController controller = Get.put(MediaController());
  final RxList<String> selectedAddOns = <String>[].obs;
  var selectedCategory = RxnString();

  AuthContollers authContollers = Get.find();

  @override
  void initState() {
    super.initState();
    callMethods();
  }

  callMethods() async {
    await authContollers.getTechnicianProfileController(id: widget.id);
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
              /// Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "technician_profile".tr, // ✅ translated
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),

              /// Body
              Expanded(
                child: Obx(() {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: authContollers.technicianProfileLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const SizedBox(height: 1),

                                /// Profile image
                                CircleAvatar(radius: 45, backgroundImage: NetworkImage(authContollers.technicianProfileData.value?.data?.technician?.profileMedia ?? "https://randomuser.me/api/portraits/men/32.jpg")),
                                const SizedBox(height: 12),

                                /// Name
                                Text(authContollers.technicianProfileData.value?.data?.technician?.name ?? "", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),

                                /// Jobs & rating
                                Text("${authContollers.technicianProfileData.value?.data?.avgRating ?? 0} • ${(authContollers.technicianProfileData.value?.data?.totalJobs)} ${"jobs".tr}", style: const TextStyle(color: Colors.black54)),

                                /// Availability
                                Text(authContollers.technicianProfileData.value?.data?.technician?.isOnline == 0 ? "not_available".tr : "available".tr, style: const TextStyle(color: Colors.black54)),
                                const SizedBox(height: 16),

                                /// Response time
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("response_time".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text("within_one_hour".tr, style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                /// About section
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("about".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 6),
                                Text(authContollers.technicianProfileData.value?.data?.technician?.description ?? "", style: const TextStyle(color: Colors.black87, height: 1.4)),
                                const SizedBox(height: 20),

                                /// Reviews
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("reviews".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 10),

                                Column(
                                  children: List.generate(
                                    authContollers.technicianProfileData.value?.reviews.length ?? 0,
                                    (index) => ReviewTile(
                                      name: authContollers.technicianProfileData.value?.reviews[index].userName ?? "",
                                      time: "",
                                      rating: (authContollers.technicianProfileData.value?.reviews[index].rating ?? 0).toInt(),
                                      review: authContollers.technicianProfileData.value?.reviews[index].reviews ?? "",
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),

                                /// Hire button
                                widget.isTechnician ? SizedBox() : CustomButton(name: "hire".tr, textColor: AppColors.whiteColor),
                              ],
                            ),
                          ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReviewTile extends StatelessWidget {
  final String name, time, review;
  final int rating;
  const ReviewTile({super.key, required this.name, required this.time, required this.rating, required this.review});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Reviewer info
            Row(
              children: [
                const CircleAvatar(radius: 18, backgroundImage: NetworkImage("https://randomuser.me/api/portraits/women/44.jpg")),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(time, style: const TextStyle(color: Colors.black54)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 6),

            /// Rating stars
            Row(children: List.generate(5, (index) => Icon(Icons.star, size: 18, color: index < rating ? Colors.black : Colors.grey[300]))),
            const SizedBox(height: 6),

            /// Review text
            Text(review, style: const TextStyle(height: 1.4)),
          ],
        ),
      ),
    );
  }
}
