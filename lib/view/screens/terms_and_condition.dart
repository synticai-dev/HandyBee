import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';

class TermsAndConditionScreen extends StatefulWidget {
  const TermsAndConditionScreen({super.key});

  @override
  State<TermsAndConditionScreen> createState() => _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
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
                      child: Center(
                        child: FittedBox(
                          child: Text(
                            'terms_conditions_title'.tr,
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
                            'handybee_terms_title'.tr,
                            style: AppTextStyles.boldTextStyle().copyWith(fontSize: 18, color: AppColors.blueColor),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text('${'effective_date'.tr}\n${'company'.tr}\n${'website'.tr}\n${'contact'.tr}', style: const TextStyle(fontSize: 14, height: 1.5)),
                        const SizedBox(height: 20),

                        _buildSection('acceptance_title'.tr, 'acceptance_desc'.tr),
                        _buildSection('eligibility_title'.tr, 'eligibility_desc'.tr),
                        _buildSection('services_title'.tr, 'services_desc'.tr),
                        _buildSection('account_title'.tr, 'account_desc'.tr),
                        _buildSection('responsibility_title'.tr, 'responsibility_desc'.tr),
                        _buildSection('rules_title'.tr, 'rules_desc'.tr),
                        _buildSection('payment_title'.tr, 'payment_desc'.tr),
                        _buildSection('liability_title'.tr, 'liability_desc'.tr),
                        _buildSection('suspension_title'.tr, 'suspension_desc'.tr),
                        _buildSection('law_title'.tr, 'law_desc'.tr),
                        _buildSection('contact_title'.tr, 'contact_desc'.tr),

                        const SizedBox(height: 20),
                        Text(
                          'policy_note'.tr,
                          style: TextStyle(fontSize: 13, color: Colors.grey[700], fontStyle: FontStyle.italic, height: 1.5),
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
          Text(description, style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
        ],
      ),
    );
  }
}
