import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/technician_profile_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/broadcast_screen.dart';
import 'package:handy_bee_app/view/screens/chat/chat_conversation.dart';
import 'package:timeago/timeago.dart' as timeago;

class TechnicianProfileScreen extends StatefulWidget {
  String? bidId;

  String? status;
  bool isBroadcastBid;
  bool isTechnician;

  final String id;
  TechnicianProfileScreen({super.key, required this.id, this.isTechnician = false, this.isBroadcastBid = false, this.bidId, this.status});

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

  RxInt selectedvalue = 2.obs;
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

                                const SizedBox(height: 10),
                                CustomButton(
                                  name: "Send Message",
                                  color: AppColors.whiteColor,
                                  borderColor: AppColors.primaryColor,
                                  textColor: AppColors.primaryColor,
                                  onTap: () {
                                    Get.to(
                                      () => ChatScreen(
                                        chatId: authContollers.technicianProfileData.value?.data?.technician?.chatId ?? "",
                                        imagePic: authContollers.technicianProfileData.value?.data?.technician?.profileMedia ?? "",
                                        name: authContollers.technicianProfileData.value?.data?.technician?.name ?? "",
                                        receiverId: (authContollers.technicianProfileData.value?.data?.technician?.userId ?? 0).toString(),
                                        contactNumber: '',
                                        isUserAlreadyExsist: false,
                                      ),
                                    );
                                  },
                                ),

                                const SizedBox(height: 16),

                                /// Response time
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("response_time".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text("within_one_hour".tr, style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Skills badges".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.technicianProfileData.value?.data?.technician?.categoryName ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Languages Spoken".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.technicianProfileData.value?.data?.technician?.language ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("KYC/ID", style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.technicianProfileData.value?.data?.technician?.status ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                /// About section
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("about".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 6),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(authContollers.technicianProfileData.value?.data?.technician?.description ?? "", style: const TextStyle(color: Colors.black87, height: 1.4)),
                                ),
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
                                      media: authContollers.technicianProfileData.value?.data?.technician?.profileMedia ?? "https://randomuser.me/api/portraits/women/44.jpg",
                                      imageUrls: authContollers.technicianProfileData.value?.reviews[index].acceptTaskMedia,
                                      name: authContollers.technicianProfileData.value?.reviews[index].userName ?? "",
                                      time: authContollers.technicianProfileData.value?.reviews[index].createdAt ?? DateTime.now(),
                                      rating: (authContollers.technicianProfileData.value?.reviews[index].rating ?? 0).toInt(),
                                      review: authContollers.technicianProfileData.value?.reviews[index].reviews ?? "",
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),

                                /// Hire button
                                widget.isTechnician
                                    ? SizedBox()
                                    : widget.isBroadcastBid
                                    ? Column(
                                        children: [
                                          CustomButton(
                                            isLoading: selectedvalue.value == 0 && authContollers.acceptRejectBroadcastJobLoading.value ? true : false,
                                            onTap: () async {
                                              selectedvalue.value = 0;

                                              await authContollers.acceptRejectBroadcastBidController(id: widget.bidId ?? "", status: "accepted").then((value) {
                                                Get.off(() => BottomNavScreen());
                                              });
                                            },
                                            name: "hire".tr,
                                            textColor: AppColors.whiteColor,
                                          ),
                                          SizedBox(height: 10),
                                          CustomButton(
                                            isLoading: selectedvalue.value == 1 && authContollers.acceptRejectBroadcastJobLoading.value ? true : false,
                                            onTap: () async {
                                              selectedvalue.value = 1;
                                              await authContollers.acceptRejectBroadcastBidController(id: widget.bidId ?? "", status: "rejected").then((value) {
                                                Get.off(() => BroadCastScreen());
                                              });
                                            },

                                            name: "Rebroadcast job",
                                            textColor: AppColors.primaryColor,
                                            color: AppColors.whiteColor,
                                            borderColor: AppColors.primaryColor,
                                          ),
                                        ],
                                      )
                                    : CustomButton(onTap: () async {}, name: "hire".tr, textColor: AppColors.whiteColor),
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
  final String name, review;
  final DateTime? time;
  final int rating;
  final String media;
  final List<AcceptTaskMedia>? imageUrls;

  const ReviewTile({super.key, required this.name, required this.time, required this.rating, required this.review, this.imageUrls, required this.media});

  @override
  Widget build(BuildContext context) {
    final timeAgo = timeago.format(time!, locale: 'en_short'); // or 'en', 'fr', etc.

    return Card(
      elevation: 0.5,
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(radius: 18, backgroundImage: NetworkImage(media)),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(timeAgo, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            /// Rating stars
            Row(children: List.generate(5, (index) => Icon(Icons.star, size: 18, color: index < rating ? Colors.black : Colors.grey[300]))),
            const SizedBox(height: 8),

            /// Review images
            if (imageUrls != null && imageUrls!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      imageUrls?.length ?? 0,
                      (index) => Container(
                        margin: const EdgeInsets.only(right: 6),
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(image: NetworkImage(imageUrls![index].media!), fit: BoxFit.cover),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            /// Review text
            Text(review, style: const TextStyle(height: 1.4, fontSize: 13.5)),
          ],
        ),
      ),
    );
  }
}
