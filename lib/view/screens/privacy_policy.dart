import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  final AuthContollers authContollers = Get.find();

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
                      child: FittedBox(
                        child: Center(
                          child: Text(
                            "privacy_policy".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w600),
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
                child: Container(
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "policy_title".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(fontSize: 18, color: AppColors.blueColor),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text("policy_info".tr, style: const TextStyle(fontSize: 14, height: 1.5)),
                        const SizedBox(height: 20),

                        _buildSection("section1_title".tr, "section1_desc".tr),
                        _buildSection("section2_title".tr, "section2_desc".tr),
                        _buildSection("section3_title".tr, "section3_desc".tr),
                        _buildSection("section4_title".tr, "section4_desc".tr),
                        _buildSection("section5_title".tr, "section5_desc".tr),
                        _buildSection("section6_title".tr, "section6_desc".tr),
                        _buildSection("section7_title".tr, "section7_desc".tr),
                        _buildSection("section8_title".tr, "section8_desc".tr),
                        _buildSection("section9_title".tr, "section9_desc".tr),
                        _buildSection("section10_title".tr, "section10_desc".tr),
                        _buildSection("section11_title".tr, "section11_desc".tr),
                        _buildSection("section12_title".tr, "section12_desc".tr),
                        _buildSection("section13_title".tr, "section13_desc".tr),

                        const SizedBox(height: 20),
                        Text(
                          "policy_footer".tr,
                          style: const TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic, height: 1.5),
                        ),
                        const SizedBox(height: 30),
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

  /// Helper widget for section heading + text
  Widget _buildSection(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.boldTextStyle().copyWith(fontSize: 15.5, color: Colors.black87, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(description.trim(), style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
        ],
      ),
    );
  }
}
