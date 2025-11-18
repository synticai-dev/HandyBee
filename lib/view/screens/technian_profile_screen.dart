import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/media_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/models/technician_profile_model.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/broadcast_screen.dart';
import 'package:handy_bee_app/view/screens/chat/chat_conversation.dart';
import 'package:handy_bee_app/view/screens/edit_profile_screen.dart';
import 'package:handy_bee_app/view/screens/view_bids_screen.dart';
import 'package:timeago/timeago.dart' as timeago;

class TechnicianProfileScreen extends StatefulWidget {
  String? bidId;
  bool? isRehire;
  String? status;
  bool isBroadcastBid;
  bool isTechnician;
  final String id;

  TechnicianProfileScreen({super.key, required this.id, this.isTechnician = false, this.isBroadcastBid = false, this.bidId, this.status, this.isRehire = false});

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
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          child: Text(
                            "technician_profile".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                    Expanded(child: SizedBox()),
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

                                GestureDetector(
                                  onTap: () {
                                    Get.to(() => EditProfileScreen(isTechnician: true, isUser: false));
                                  },
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(color: Colors.black12, shape: BoxShape.circle),
                                      child: Icon(Icons.edit_outlined),
                                    ),
                                  ),
                                ),

                                /// Profile image
                                Container(
                                  height: 80,
                                  width: 80,
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.black12),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: CachedNetworkImage(
                                      imageUrl: authContollers.technicianProfileData.value?.data?.technician?.profileMedia ?? "https://media.istockphoto.com/id/2212478721/vector/minimalistic-grey-silhouette-of-unidentified-man.jpg?s=612x612&w=0&k=20&c=Dw0xLhcc8a2opQYXMjqyTnNjRMmqMc860KUSvE5oAec=",
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                      errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                /// Name
                                Text(authContollers.technicianProfileData.value?.data?.technician?.name ?? "", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),

                                /// Jobs & rating
                                Text("${authContollers.technicianProfileData.value?.data?.avgRating ?? 0} • ${(authContollers.technicianProfileData.value?.data?.totalJobs)} ${"jobs".tr}", style: const TextStyle(color: Colors.black54)),

                                /// Availability
                                Text(authContollers.technicianProfileData.value?.data?.technician?.isOnline == 0 ? "not_available".tr : "available".tr, style: const TextStyle(color: Colors.black54)),

                                const SizedBox(height: 10),
                                widget.isTechnician
                                    ? const SizedBox()
                                    : CustomButton(
                                        name: "send_message".tr,
                                        color: AppColors.whiteColor,
                                        borderColor: AppColors.primaryColor,
                                        textColor: AppColors.primaryColor,
                                        onTap: () {
                                          Get.to(
                                            () => ChatScreen(
                                              chatId: authContollers.technicianProfileData.value?.data?.technician?.chatId ?? "",
                                              imagePic: authContollers.technicianProfileData.value?.data?.technician?.profileMedia ?? "",
                                              name: authContollers.technicianProfileData.value?.data?.technician?.username ?? "",
                                              receiverId: (authContollers.technicianProfileData.value?.data?.technician?.userId ?? 0).toString(),
                                              contactNumber: '',
                                              isUserAlreadyExsist: authContollers.technicianProfileData.value?.data?.technician?.chatId == null ? false : true,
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
                                const SizedBox(height: 10),

                                /// Skills
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("skills_badges".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.technicianProfileData.value?.data?.technician?.categoryName ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                /// Languages
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("languages_spoken".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.technicianProfileData.value?.data?.technician?.language ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                /// KYC
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("kyc_id".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.technicianProfileData.value?.data?.technician?.status ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                /// About
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("about".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 6),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(authContollers.technicianProfileData.value?.data?.technician?.description ?? "Not Added", style: const TextStyle(color: Colors.black87, height: 1.4)),
                                ),
                                const SizedBox(height: 20),

                                /// Reviews
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("reviews".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 10),

                                (authContollers.technicianProfileData.value?.reviews.length ?? 0) < 1
                                    ? Center(child: Text("No Review available"))
                                    : Column(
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
                                    ? const SizedBox()
                                    : widget.isBroadcastBid
                                    ? Column(
                                        children: [
                                          CustomButton(
                                            isLoading: selectedvalue.value == 0 && authContollers.acceptRejectBroadcastJobLoading.value,
                                            onTap: () async {
                                              selectedvalue.value = 0;
                                              await authContollers.acceptRejectBroadcastBidController(id: widget.bidId ?? "", status: "accepted").then((value) {
                                                Get.offAll(() => BottomNavScreen());
                                              });
                                            },
                                            name: "hire".tr,
                                            textColor: AppColors.whiteColor,
                                          ),
                                          const SizedBox(height: 10),
                                          CustomButton(
                                            indicatorColor: AppColors.primaryColor,
                                            isLoading: selectedvalue.value == 1 && authContollers.acceptRejectBroadcastJobLoading.value,
                                            onTap: () async {
                                              selectedvalue.value = 1;
                                              await authContollers.acceptRejectBroadcastBidController(id: widget.bidId ?? "", status: "rejected").then((value) {
                                                Get.off(() => BroadCastScreen());
                                              });
                                            },
                                            name: "rebroadcast_job".tr,
                                            textColor: AppColors.primaryColor,
                                            color: AppColors.whiteColor,
                                            borderColor: AppColors.primaryColor,
                                          ),
                                        ],
                                      )
                                    : Obx(() {
                                        return CustomButton(
                                          isLoading: authContollers.acceptBidLoadingMap[1] ?? false,
                                          onTap: () async {
                                            widget.isRehire ?? true
                                                ? Get.to(() => BookCleaningScreen(technicianId: (authContollers.technicianProfileData.value?.data?.technician?.id ?? 0).toString(), index: 0, categoryId: (authContollers.technicianProfileData.value?.data?.technician?.categoryId ?? 0).toString()))
                                                : await authContollers.acceptBidController(id: widget.bidId ?? "", index: 1).then((value) {
                                                    if (value == true) {
                                                      Get.offAll(() => BottomNavScreen());
                                                    }
                                                  });
                                          },
                                          name: widget.isRehire ?? true ? "rehire".tr : "hire".tr,
                                          textColor: AppColors.whiteColor,
                                        );
                                      }),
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
    final timeAgo = timeago.format(time!, locale: 'en_short');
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
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: media,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                      errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                    ),
                  ),
                ),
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
            Row(children: List.generate(5, (index) => Icon(Icons.star, size: 18, color: index < rating ? Colors.black : Colors.grey[300]))),
            const SizedBox(height: 8),
            if (imageUrls != null && imageUrls!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      imageUrls?.length ?? 0,
                      (index) => GestureDetector(
                        onTap: () {
                          var mediaurl = imageUrls![index].media;
                          Get.to(() => ImageViewerScreen(imageUrl: mediaurl ?? ""));
                        },
                        child: Container(
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          height: 55,
                          width: 55,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.black12),
                          ),
                          child: ClipRRect(
                            child: CachedNetworkImage(
                              imageUrl: imageUrls![index].media!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            Text(review, style: const TextStyle(height: 1.4, fontSize: 13.5)),
          ],
        ),
      ),
    );
  }
}
