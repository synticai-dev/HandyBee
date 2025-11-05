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
import 'package:handy_bee_app/view/screens/change_password.dart';
import 'package:handy_bee_app/view/screens/delete_account_screen.dart';
import 'package:handy_bee_app/view/screens/language_screen.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/notification_alert.dart';
import 'package:handy_bee_app/view/screens/privacy_policy.dart';
import 'package:handy_bee_app/view/screens/reset_password.dart';
import 'package:handy_bee_app/view/screens/techinian_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:handy_bee_app/view/screens/technician_bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/technician_homescreen.dart';
import 'package:handy_bee_app/view/screens/terms_and_condition.dart';

class SettingsScreen extends StatefulWidget {
  bool isTechnician;
  SettingsScreen({super.key, this.isTechnician = false});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
  Future<void> showLogoutDialog(BuildContext context, AuthContollers authController) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Deactivate Account", style: TextStyle(fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Do you want to Deactivate account?"),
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
                            isLoading: authController.deactivateAccountLoading.value,
                            textColor: AppColors.whiteColor,
                            name: "Deactivate",
                            onTap: () async {
                              await authController.deactivateAccountController().then((value) {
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
}

class _SettingsScreenState extends State<SettingsScreen> {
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
                child: Center(
                  child: Text(
                    "Settings",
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
                        /// --- Wallet Balance ---

                        /// --- Menu List ---
                        _buildMenuItem(Icons.privacy_tip_outlined, "Privacy Policy", () {
                          Get.to(() => PrivacyPolicyScreen());
                        }),
                        _buildMenuItem(Icons.notifications_none, "Notification Preferences", () {
                          Get.to(() => NotificationsAlertScreen());
                        }),
                        _buildMenuItem(Icons.privacy_tip_outlined, "Terms & Conditions", () {
                          Get.to(() => TermsAndConditionScreen());
                        }),
                        _buildMenuItem(Icons.lock_outline, "Change Password", () {
                          Get.to(() => ChangePasswordScreen());
                        }),
                        _buildMenuItem(Icons.privacy_tip_outlined, "App Version", () {
                          widget.isTechnician ? Get.off(() => BottomNavScreen()) : Get.off(() => TechnicianBottomNavScreen());
                        }),
                        _buildMenuItem(Icons.password, "Deactivate Account", () {
                          SettingsScreen().showLogoutDialog(context, authController);
                        }),
                        _buildMenuItem(Icons.delete_outline, "Delete Account", () {
                          Get.off(() => DeleteAccountScreen());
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
