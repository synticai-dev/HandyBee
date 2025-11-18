import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/chat/support_chat_screen.dart';
import 'package:handy_bee_app/view/screens/language_screen.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';
import 'package:handy_bee_app/view/screens/my_promotions.dart';
import 'package:handy_bee_app/view/screens/my_wallet_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/settings_screen.dart';
import 'package:handy_bee_app/view/screens/support_screen.dart';
import 'package:handy_bee_app/view/screens/techinian_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:handy_bee_app/view/screens/technician_bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/user_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onVisible;

  bool isTechnician;
  ProfileScreen({super.key, this.isTechnician = false, this.onVisible});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? selectedCity;
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();

  AuthContollers authController = Get.find();
  final RxList<String> selectedAddOns = <String>[].obs;

  @override
  void initState() {
    super.initState();
  }

  callMethods() async {
    widget.isTechnician ? null : await authController.getUserProfileDataController();
    await authController.setUserOnlineStatus(true);
  }

  @override
  Widget build(BuildContext context) {
    widget.onVisible?.call();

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
                child: Center(
                  child: Text(
                    "user_profile".tr,
                    style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                  ),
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
                        GestureDetector(
                          onTap: () {
                            widget.isTechnician ? Get.to(() => TechnicianProfileScreen(isTechnician: true, id: authController.userProfileData.value?.data?.technicianId ?? "")) : null;
                          },
                          child: Row(
                            children: [
                              Container(
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                decoration: BoxDecoration(shape: BoxShape.circle),
                                height: 50,
                                width: 50,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: widget.isTechnician
                                        ? authController.technicianProfileData.value?.data?.technician?.profileMedia ?? ""
                                        : authController.userProfileData.value?.data?.media ?? "https://media.istockphoto.com/id/2212478721/vector/minimalistic-grey-silhouette-of-unidentified-man.jpg?s=612x612&w=0&k=20&c=Dw0xLhcc8a2opQYXMjqyTnNjRMmqMc860KUSvE5oAec=",
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                    errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                  ),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      widget.isTechnician ? authController.technicianProfileData.value?.data?.technician?.name ?? "" : authController.userProfileData.value?.data?.name ?? "",
                                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      widget.isTechnician ? authController.technicianProfileData.value?.data?.technician?.phone ?? "" : authController.userProfileData.value?.data?.phone ?? "",
                                      style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        /// --- Wallet Balance ---
                        GestureDetector(
                          onTap: () {
                            Get.to(() => MyWalletScreen());
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              gradient: LinearGradient(colors: [Colors.blueGrey, Colors.orange]),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "wallet_balance".tr,
                                  style: TextStyle(color: Colors.white, fontSize: 14.sp),
                                ),
                                Text(
                                  "Rs. 1,250",
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),

                        _buildMenuItem(Icons.card_giftcard, "view_profile".tr, () {
                          widget.isTechnician ? Get.to(() => TechnicianProfileScreen(isTechnician: true, id: authController.userProfileData.value?.data?.technicianId ?? "")) : Get.to(() => UserProfileScreen(id: '', bidId: '', isBroadcastBid: false, isRehire: true));
                        }),

                        /// --- Menu List ---
                        _buildMenuItem(Icons.card_giftcard, "promotions".tr, () {
                          Get.to(() => MyPromotionsScreen());
                        }),
                        _buildMenuItem(Icons.notifications_none, "notifications".tr, () {
                          Get.to(() => AllNotificationsScreen());
                        }),
                        _buildMenuItem(Icons.help_outline, "support".tr, () {
                          print("status= ${authController.chatStatus.value.toLowerCase()}");
                          authController.chatStatus.value.toLowerCase() == "close"
                              ? Get.to(() => SupportScreen())
                              : authController.chatStatus.value.toLowerCase() == "waiting"
                              ? showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                    title: Center(
                                      child: Text("Under Review", style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                    content: SizedBox(
                                      width: 400,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(textAlign: TextAlign.center, "Your ticket is under review. Please check back soon."),
                                          const SizedBox(height: 20),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: CustomButton(textColor: AppColors.whiteColor, name: "Okay".tr, onTap: () => Navigator.pop(context)),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : Get.to(() => SupportChatScreen());
                        }),
                        _buildMenuItem(Icons.language, "language".tr, () {
                          Get.to(() => LanguageScreen());
                        }),
                        _buildMenuItem(Icons.settings, "settings".tr, () {
                          Get.to(() => SettingsScreen());
                        }),
                        (authController.userProfileData.value?.data?.role ?? "") == "worker"
                            ? _buildMenuItem(Icons.build_outlined, widget.isTechnician ? "switch_to_user".tr : "technician_dashboard".tr, () {
                                widget.isTechnician ? Get.off(() => BottomNavScreen()) : Get.off(() => TechnicianBottomNavScreen());
                              })
                            : _buildMenuItem(Icons.build_outlined, "become_technician".tr, () {
                                Get.to(() => BecomeTechnicianStepOne(email: authController.userProfileData.value?.data?.email ?? ""));
                              }),
                        _buildMenuItem(Icons.logout, "logout".tr, () {
                          showLogoutDialog(context);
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

  Future<void> showLogoutDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("logout".tr, style: TextStyle(fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("logout_question".tr),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomButton(textColor: AppColors.primaryColor, color: Colors.white, borderColor: AppColors.primaryColor, name: "cancel".tr, onTap: () => Navigator.pop(context)),
                  ),
                  const SizedBox(width: 10),
                  StatefulBuilder(
                    builder: (context, asyncSnapshot) {
                      return Expanded(
                        child: Obx(() {
                          return CustomButton(
                            isLoading: authController.logoutLoading.value,
                            textColor: AppColors.whiteColor,
                            name: "logout".tr,
                            onTap: () async {
                              await authController.logoutController().then((value) {
                                if (value == true) {
                                  Get.offAll(() => LoginScreen());
                                }
                              });
                            },
                          );
                        }),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, void Function()? ontap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueGrey),
      title: Text(title, style: TextStyle(fontSize: 14.sp)),
      trailing: Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: EdgeInsets.zero,
      onTap: ontap,
    );
  }
}
