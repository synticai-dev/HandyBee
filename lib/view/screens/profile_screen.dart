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

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? selectedCity;
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();

  AuthContollers authController = Get.find();
  // Add-ons
  final RxList<String> selectedAddOns = <String>[].obs;

  final List<Map<String, dynamic>> addOns = [
    {"name": "Deep Clean", "price": 500},
    {"name": "Sofa Shampoo", "price": 700},
    {"name": "Full House Clean", "price": 1500},
  ];

  int get basePrice => 500;
  int get addOnTotal => selectedAddOns.fold(0, (sum, name) {
    final addOn = addOns.firstWhere((a) => a["name"] == name);
    return sum + (addOn["price"] as int);
  });

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authController.getProfileDataController();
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
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "Profile",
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
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 28.r,
                              backgroundImage: NetworkImage(authController.profileData.value?.data?.media ?? ""), // replace with networkImage if needed
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  authController.profileData.value?.data?.name ?? "",
                                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  authController.profileData.value?.data?.phone ?? "",
                                  style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        /// --- Wallet Balance ---
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            gradient: LinearGradient(colors: [Colors.blueGrey, Colors.orange]),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Wallet Balance",
                                style: TextStyle(color: Colors.white, fontSize: 14.sp),
                              ),
                              Text(
                                "Rs. 1,250",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),

                        /// --- Menu List ---
                        _buildMenuItem(Icons.card_giftcard, "Promotions"),
                        _buildMenuItem(Icons.notifications_none, "Notifications"),
                        _buildMenuItem(Icons.help_outline, "Support"),
                        _buildMenuItem(Icons.settings_outlined, "Settings"),
                        (authController.profileData.value?.data?.role ?? "") == "worker" ? SizedBox() : _buildMenuItem(Icons.build_outlined, "Become a Technician"),
                        _buildMenuItem(Icons.logout, "Logout"),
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

  Widget _buildMenuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueGrey),
      title: Text(title, style: TextStyle(fontSize: 14.sp)),
      trailing: Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: EdgeInsets.zero,
      onTap: () {}, // handle tap
    );
  }
}
