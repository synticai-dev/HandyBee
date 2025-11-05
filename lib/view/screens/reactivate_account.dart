import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';
import 'package:handy_bee_app/view/screens/settings_screen.dart';
import 'package:handy_bee_app/view/screens/technician_bottom_nav_screen.dart';

class ReactivateAccountScreen extends StatefulWidget {
  ReactivateAccountScreen({super.key});

  @override
  State<ReactivateAccountScreen> createState() => _ReactivateAccountScreenState();
}

class _ReactivateAccountScreenState extends State<ReactivateAccountScreen> {
  final AuthContollers authContollers = Get.find();

  TextEditingController messageController = TextEditingController();
  TextEditingController budgetController = TextEditingController();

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
                          "Reactivate Account",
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
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 32),

                          const Text(
                            "Are you sure you want to reactivate your account?",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            "Your account will be restored, and you’ll regain full access to your data and activity.",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14.5, color: Colors.black87, height: 1.5),
                          ),

                          const SizedBox(height: 40),

                          // Delete Account Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                    title: Text("Reactivate", style: TextStyle(fontWeight: FontWeight.bold)),
                                    content: SizedBox(
                                      width: 400,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text("Do you want to reactivate account?"),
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
                                                        isLoading: authContollers.reactivateAccountLoading.value,
                                                        textColor: AppColors.whiteColor,
                                                        name: "Reactivate",
                                                        onTap: () async {
                                                          await authContollers.reactivateAccountController().then((value) {
                                                            if (value == true) {
                                                              Get.offAll(() => BottomNavScreen());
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
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text(
                                "Reactivate Account",
                                style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Deactivate Button
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () {
                                showLogoutDialog(context);
                              },
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                                side: const BorderSide(color: Colors.orange, width: 1.2),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text(
                                "Logout Instead",
                                style: TextStyle(color: Colors.orange, fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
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
                            isLoading: authContollers.logoutLoading.value,
                            textColor: AppColors.whiteColor,
                            name: "logout".tr,
                            onTap: () async {
                              await authContollers.logoutController().then((value) {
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
