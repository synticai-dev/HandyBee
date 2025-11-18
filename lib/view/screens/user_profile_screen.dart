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

class UserProfileScreen extends StatefulWidget {
  String? bidId;
  bool? isRehire;
  String? status;
  bool isBroadcastBid;
  bool isTechnician;
  final String id;

  UserProfileScreen({super.key, required this.id, this.isTechnician = false, this.isBroadcastBid = false, this.bidId, this.status, this.isRehire = false});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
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
    // await authContollers.getTechnicianProfileController(id: widget.id);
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
                            "user_profile".tr,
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

                                Align(
                                  alignment: Alignment.centerRight,
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.to(() => EditProfileScreen(isTechnician: false, isUser: true));
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(color: Colors.black12, shape: BoxShape.circle),
                                      child: Icon(Icons.edit_outlined),
                                    ),
                                  ),
                                ),

                                /// Profile image
                                Container(
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.black12),
                                  ),
                                  child: ClipRRect(
                                    child: CachedNetworkImage(
                                      imageUrl: authContollers.userProfileData.value?.data?.media ?? "https://media.istockphoto.com/id/2212478721/vector/minimalistic-grey-silhouette-of-unidentified-man.jpg?s=612x612&w=0&k=20&c=Dw0xLhcc8a2opQYXMjqyTnNjRMmqMc860KUSvE5oAec=",
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                      errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                /// Name
                                Text(
                                  textAlign: TextAlign.center,
                                  authContollers.userProfileData.value?.data?.name ?? "",
                                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),

                                /// Jobs & rating
                                const SizedBox(height: 16),

                                /// Response time
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("email".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.userProfileData.value?.data?.email ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                /// Skills
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("phone".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                    Text(authContollers.userProfileData.value?.data?.phone ?? "", style: const TextStyle(color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                /// Languages
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     Text(" ".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                //     Text(authContollers.userProfileData.value?.data?. ?? "", style: const TextStyle(color: Colors.black54)),
                                //   ],
                                // ),
                                // const SizedBox(height: 10),

                                /// KYC
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     Text("kyc_id".tr, style: const TextStyle(fontWeight: FontWeight.w500)),
                                //     Text(authContollers.technicianProfileData.value?.data?.technician?.status ?? "", style: const TextStyle(color: Colors.black54)),
                                //   ],
                                // ),
                                // const SizedBox(height: 16),

                                // /// About
                                // Align(
                                //   alignment: Alignment.centerLeft,
                                //   child: Text("about".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                // ),
                                // const SizedBox(height: 6),
                                // Align(
                                //   alignment: Alignment.centerLeft,
                                //   child: Text(authContollers.technicianProfileData.value?.data?.technician?.description ?? "", style: const TextStyle(color: Colors.black87, height: 1.4)),
                                // ),
                                // const SizedBox(height: 20),

                                // /// Reviews
                                // Align(
                                //   alignment: Alignment.centerLeft,
                                //   child: Text("reviews".tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                // ),
                                // const SizedBox(height: 10),

                                // const SizedBox(height: 10),

                                /// Hire button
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
