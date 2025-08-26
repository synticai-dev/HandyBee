import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/techinian_screen.dart';

class SelectRoleScreen extends StatelessWidget {
  String email;
  SelectRoleScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.04),

              /// Title
              Text("select_your_role".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 22, color: AppColors.blueColor)),
              SizedBox(height: size.height * 0.04),

              /// Customers Card
              RoleCard(
                title: "customers".tr,
                subtitle: "customers_subtitle".tr,
                onTap: () {
                  Get.off(() => HomeScreen());
                },
              ),
              SizedBox(height: size.height * 0.02),

              /// Technician Card
              RoleCard(
                title: "technician".tr,
                subtitle: "technician_subtitle".tr,
                onTap: () {
                  Get.off(() => BecomeTechnicianStepOne(email: email));

                  // Navigate to Technician Flow
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const RoleCard({super.key, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.025),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8, spreadRadius: 1, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16, color: AppColors.blackColor)),
            SizedBox(height: size.height * 0.005),
            Text(subtitle, style: AppTextStyles.simpleTextStyle().copyWith(color: Colors.grey[700], fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
